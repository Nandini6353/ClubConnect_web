using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection;
using System.Text;

namespace ClubConnect
{
    // Minimal data layer (ADO.NET / SQL Server). Same table names + columns as the original EF Core model.
    public class TableSet<T> where T : class, new()
    {
        public List<T> Pending = new List<T>();
        public void Add(T x) { Pending.Add(x); }
        public void AddRange(params T[] xs) { Pending.AddRange(xs); }
        public void AddRange(IEnumerable<T> xs) { Pending.AddRange(xs); }
    }

    public class AppDb : IDisposable
    {
        public TableSet<Club> Clubs = new TableSet<Club>();
        public TableSet<Evt> Events = new TableSet<Evt>();
        public TableSet<Student> Students = new TableSet<Student>();
        public TableSet<Req> Requests = new TableSet<Req>();
        public TableSet<AdminInfo> AdminUsers = new TableSet<AdminInfo>();
        public TableSet<Notification> Notifications = new TableSet<Notification>();
        public TableSet<Ann> Anns = new TableSet<Ann>();
        public TableSet<AClub> AClubs = new TableSet<AClub>();
        public TableSet<AEvent> AEvents = new TableSet<AEvent>();

        public void SaveChanges()
        {
            Flush(Clubs.Pending); Flush(Events.Pending); Flush(Students.Pending); Flush(Requests.Pending);
            Flush(AdminUsers.Pending); Flush(Notifications.Pending); Flush(Anns.Pending); Flush(AClubs.Pending); Flush(AEvents.Pending);
        }
        static void Flush<T>(List<T> l) where T : class, new() { foreach (var x in l) Sql.Insert(x); l.Clear(); }
        public void Dispose() { }
    }

    // reflection based mini-ORM
    public static class Sql
    {
        public static readonly Dictionary<Type, string> Tables = new Dictionary<Type, string> {
            { typeof(Club), "Clubs" }, { typeof(Evt), "Events" }, { typeof(Student), "Students" },
            { typeof(Req), "MembershipRequests" }, { typeof(AdminInfo), "AdminUsers" }, { typeof(Notification), "Notifications" },
            { typeof(Ann), "Announcements" }, { typeof(AClub), "AdminClubs" }, { typeof(AEvent), "AdminEvents" } };

        public static string Conn
        {
            get
            {
                var c = ConfigurationManager.ConnectionStrings["ClubConnectDb"];
                return c != null ? c.ConnectionString : @"Server=(localdb)\MSSQLLocalDB;Database=ClubConnectDb;Trusted_Connection=True;";
            }
        }

        static PropertyInfo[] Props(Type t)
        {
            return t.GetProperties(BindingFlags.Public | BindingFlags.Instance).Where(p => p.CanRead && p.CanWrite).ToArray();
        }

        public static void Exec(string sql, Action<SqlCommand> prm = null, string conn = null)
        {
            using (var c = new SqlConnection(conn ?? Conn))
            using (var cmd = new SqlCommand(sql, c))
            {
                if (prm != null) prm(cmd);
                c.Open(); cmd.ExecuteNonQuery();
            }
        }

        public static void EnsureDatabase()
        {
            var b = new SqlConnectionStringBuilder(Conn);
            string name = b.InitialCatalog; b.InitialCatalog = "master";
            Exec("IF DB_ID(@n) IS NULL EXEC('CREATE DATABASE [' + @n + ']')", c => c.Parameters.AddWithValue("@n", name), b.ConnectionString);
        }

        static string SqlType(PropertyInfo p)
        {
            if (p.PropertyType == typeof(int)) return "INT NOT NULL";
            if (p.PropertyType == typeof(bool)) return "BIT NOT NULL";
            return (p.Name == "Sid" ? "NVARCHAR(450)" : "NVARCHAR(MAX)") + " NOT NULL";
        }

        public static void EnsureTables()
        {
            foreach (var kv in Tables)
            {
                var sb = new StringBuilder();
                sb.Append("IF OBJECT_ID(N'[" + kv.Value + "]','U') IS NULL CREATE TABLE [" + kv.Value + "] (");
                sb.Append("[Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY");
                foreach (var p in Props(kv.Key)) if (p.Name != "Id") sb.Append(", [" + p.Name + "] " + SqlType(p));
                sb.Append(");");
                if (kv.Key == typeof(Student))
                    sb.Append("IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Students_Sid') CREATE UNIQUE INDEX [IX_Students_Sid] ON [Students]([Sid]);");
                Exec(sb.ToString());
            }
        }

        public static List<T> Query<T>() where T : class, new()
        {
            var list = new List<T>(); var ps = Props(typeof(T));
            using (var c = new SqlConnection(Conn))
            using (var cmd = new SqlCommand("SELECT * FROM [" + Tables[typeof(T)] + "] ORDER BY [Id]", c))
            {
                c.Open();
                using (var r = cmd.ExecuteReader())
                    while (r.Read())
                    {
                        var o = new T();
                        foreach (var p in ps)
                        {
                            object v = r[p.Name];
                            if (v == DBNull.Value) continue;
                            p.SetValue(o, v);
                        }
                        list.Add(o);
                    }
            }
            return list;
        }

        static void Fill(SqlCommand cmd, object o, PropertyInfo[] ps)
        {
            foreach (var p in ps) cmd.Parameters.AddWithValue("@" + p.Name, p.GetValue(o) ?? "");
        }

        public static void Insert<T>(T o)
        {
            var ps = Props(typeof(T)).Where(p => p.Name != "Id").ToArray();
            string sql = "INSERT INTO [" + Tables[typeof(T)] + "] (" + string.Join(",", ps.Select(p => "[" + p.Name + "]")) + ") VALUES (" +
                         string.Join(",", ps.Select(p => "@" + p.Name)) + "); SELECT CAST(SCOPE_IDENTITY() AS INT);";
            using (var c = new SqlConnection(Conn))
            using (var cmd = new SqlCommand(sql, c))
            {
                Fill(cmd, o, ps); c.Open();
                typeof(T).GetProperty("Id").SetValue(o, (int)cmd.ExecuteScalar());
            }
        }

        public static void Update<T>(T o)
        {
            var ps = Props(typeof(T)).Where(p => p.Name != "Id").ToArray();
            string sql = "UPDATE [" + Tables[typeof(T)] + "] SET " + string.Join(",", ps.Select(p => "[" + p.Name + "]=@" + p.Name)) + " WHERE [Id]=@Id";
            using (var c = new SqlConnection(Conn))
            using (var cmd = new SqlCommand(sql, c))
            {
                Fill(cmd, o, ps);
                cmd.Parameters.AddWithValue("@Id", typeof(T).GetProperty("Id").GetValue(o));
                c.Open(); cmd.ExecuteNonQuery();
            }
        }

        public static void Delete<T>(int id)
        {
            Exec("DELETE FROM [" + Tables[typeof(T)] + "] WHERE [Id]=@Id", c => c.Parameters.AddWithValue("@Id", id));
        }

        public static T Find<T>(int id) where T : class, new()
        {
            return Query<T>().FirstOrDefault(x => (int)typeof(T).GetProperty("Id").GetValue(x) == id);
        }

        public static int Count<T>()
        {
            using (var c = new SqlConnection(Conn))
            using (var cmd = new SqlCommand("SELECT COUNT(*) FROM [" + Tables[typeof(T)] + "]", c))
            { c.Open(); return (int)cmd.ExecuteScalar(); }
        }
    }

    public static partial class Db
    {
        public static string Conn { get { return Sql.Conn; } }

        public static void Init()
        {
            Sql.EnsureDatabase();
            Sql.EnsureTables();
            if (Sql.Count<Club>() == 0) Seed();
            Reload();
        }

        static void Reload()
        {
            Clubs = Sql.Query<Club>().ToArray(); Events = Sql.Query<Evt>().ToArray();
            Students = Sql.Query<Student>(); Requests = Sql.Query<Req>();
            Admin = Sql.Query<AdminInfo>().First(); Notifications = Sql.Query<Notification>();
            Anns = Sql.Query<Ann>(); AClubs = Sql.Query<AClub>(); AEvents = Sql.Query<AEvent>();
        }

        public static void ToggleStudent(int id) { var s = Sql.Find<Student>(id); if (s != null) { s.Active = !s.Active; Sql.Update(s); } Reload(); }
        public static void DeleteStudent(int id) { Sql.Delete<Student>(id); Reload(); }
        public static void SaveStudent(Student s) { try { if (s.Id == 0) Sql.Insert(s); else Sql.Update(s); } finally { Reload(); } }
        public static void SetRequest(int id, string to)
        {
            var r = Sql.Find<Req>(id); if (r == null) return; r.Status = to; Sql.Update(r);
            if (to == "approved") { var s = Sql.Query<Student>().FirstOrDefault(x => x.Sid == r.Sid); if (s != null) { s.Clubs++; Sql.Update(s); } }
            Reload();
        }
        public static void SaveClub(AClub c) { if (c.Id == 0) Sql.Insert(c); else Sql.Update(c); Reload(); }
        public static void SaveEvent(AEvent e) { if (e.Id == 0) Sql.Insert(e); else Sql.Update(e); Reload(); }
        public static void SaveAnn(Ann a) { if (a.Id == 0) Sql.Insert(a); else Sql.Update(a); Reload(); }
        public static void Remove<T>(int id) where T : class { Sql.Delete<T>(id); Reload(); }
        public static void Mutate<T>(int id, Action<T> f) where T : class, new() { var e = Sql.Find<T>(id); if (e != null) { f(e); Sql.Update(e); } Reload(); }
        public static void SaveAdmin(AdminInfo a) { Sql.Update(a); Reload(); }

        static void Seed()
        {
            var d = new AppDb();
            d.Clubs.AddRange(
      new Club{Name="Robotics & AI Club",Cat="Technical",Members=142,Role="President",Next="Tue, Mar 10 • 5:00 PM"},
      new Club{Name="Varsity Athletics",Cat="Sports",Members=320,Next="Thu, Mar 12 • 7:00 AM"},
      new Club{Name="Dramatics Society",Cat="Cultural & Arts",Members=95,Next="Mon, Mar 16 • 3:00 PM"},
      new Club{Name="Coding Syndicate",Cat="Technical",Members=410,Next="Wed, Mar 11 • 6:00 PM"},
      new Club{Name="Acoustics & Orchestra",Cat="Cultural & Arts",Members=84},
      new Club{Name="Green Earth Club",Cat="Social Work",Members=118,Next="Sat, Mar 21 • 10:00 AM"},
      new Club{Name="Lens & Media Guild",Cat="Media & Press",Members=72},
      new Club{Name="Literary Circle",Cat="Cultural & Arts",Members=63},
      new Club{Name="Debate & Model UN",Cat="Social Work",Members=110,Role="Liaison",Next="Fri, Mar 13 • 4:30 PM"});
    d.Events.AddRange(
      new Evt{Date="MAR 20",Title="Annual Tech Hackathon 2026",By="Robotics & AI Club",Venue="Main Seminar Hall",Iso="2026-03-20",Type="competitions"},
      new Evt{Date="APR 02",Title="Spring Football Championship",By="Varsity Athletics",Venue="Main Arena",Iso="2026-04-02",Type="competitions"},
      new Evt{Date="APR 15",Title="Exhibition of Fine Arts",By="Art Guild",Venue="Gallery Room 3B",Iso="2026-04-15",Type="cultural"},
      new Evt{Date="MAY 01",Title="Spring Classical Evening",By="Acoustics Club",Venue="Auditorium Annex",Iso="2026-05-01",Type="cultural"},
      new Evt{Date="MAY 10",Title="Green Canopy Plantation Drive",By="Green Earth Club",Venue="North Campus Grounds",Iso="2026-05-10",Type="workshops"},
      new Evt{Date="MAY 24",Title="Youth Mock Parliament 2026",By="Debate Society",Venue="Conference Suite C",Iso="2026-05-24",Type="competitions"},
      new Evt{Date="FEB 10",Title="Global Climate Summit Panel",By="Green Earth Club",Venue="Auditorium C",Iso="2026-02-10",Type="workshops",Past=true},
      new Evt{Date="FEB 18",Title="Hamlet in Spring (Play)",By="Dramatics Society",Venue="Main Auditorium",Iso="2026-02-18",Type="cultural",Past=true});
    d.Students.AddRange(
      new Student{Name="Radhika Mehta",Sid="ST-2024-912",Email="radhika.mehta@univ.ac.in",Phone="+91 98250 47213",Year="3rd",Clubs=6},
      new Student{Name="Krish Gayakwad",Sid="ST-2024-118",Email="krish@univ.ac.in",Phone="+91 98240 11876",Dept="Mechanical Eng.",Year="4th",Clubs=3},
      new Student{Name="Neel Panchasara",Sid="ST-2023-741",Email="npanchasara@univ.ac.in",Phone="+91 97270 33418",Dept="Electrical Eng.",Year="4th",Clubs=1,Active=false},
      new Student{Name="Sakshi Thakkar",Sid="ST-2024-002",Email="sthakkar@univ.ac.in",Phone="+91 99090 25671",Dept="Performing Arts",Year="3rd",Clubs=5},
      new Student{Name="Dev Shah",Sid="ST-2024-415",Email="dshah@univ.ac.in",Phone="+91 98980 76543",Dept="Sports Science",Year="3rd",Clubs=2,Active=false},
      new Student{Name="Ankit Patel",Sid="ST-2025-118",Email="apatel@univ.ac.in",Phone="+91 90990 12345",Year="2nd",Clubs=2},
      new Student{Name="Priya Patel",Sid="ST-2025-052",Email="ppatel@univ.ac.in",Phone="+91 98791 56789",Dept="Performing Arts",Year="2nd",Clubs=1});
    d.Requests.AddRange(
      new Req{Name="Radhika Mehta",Sid="ST-2024-912",Club="Robotics & AI Club",Date="Oct 14, 2026",Msg="Interested in AI computer vision labs and projects."},
      new Req{Name="Ankit Patel",Sid="ST-2025-118",Club="Varsity Athletics",Date="Oct 13, 2026",Msg="Experienced varsity level striker."},
      new Req{Name="Priya Patel",Sid="ST-2025-052",Club="Dramatics Society",Date="Oct 12, 2026",Msg="Keen on acting, took part in school theatre."},
      new Req{Name="Neel Panchasara",Sid="ST-2023-741",Club="Green Earth Club",Date="Oct 12, 2026",Msg="Passionate about sustainable waste management."},
      new Req{Name="Krish Gayakwad",Sid="ST-2024-118",Club="Coding Syndicate",Date="Oct 11, 2026",Msg="Looking forward to learning systems architecture."},
      new Req{Name="Sakshi Thakkar",Sid="ST-2024-002",Club="Lens & Media Guild",Date="Oct 09, 2026",Msg="Have my own DSLR, keen on covering events.",Status="approved"},
      new Req{Name="Dev Shah",Sid="ST-2024-415",Club="Varsity Athletics",Date="Oct 08, 2026",Msg="Midfielder looking to join Spring championship.",Status="rejected"});
    d.AdminUsers.Add(new AdminInfo{Name="Dr. Rajesh Sharma",Email="rsharma@university.ac.in",Phone="+91 98250 11122",Office="Dean Office 302A, Student Annex Block"});
    d.Notifications.AddRange(
      new Notification{Title="New event proposed: Robotics Fall Expo",Message="Robotics & AI Club scheduled a venue request for Oct 12th.",TimeAgo="10 mins ago",Unread=true,Category="clubs"},
      new Notification{Title="Urgent Change: Football Championship location",Message="Varsity Athletics moved the match to Arena B.",TimeAgo="42 mins ago",Unread=true,Category="events"},
      new Notification{Title="Club dues payment received",Message="Your semester payment of ₹500 for Coding Syndicate was processed.",TimeAgo="2 hours ago",Unread=true,Category="clubs"},
      new Notification{Title="Presidential Announcement: Coding Syndicate",Message="A mandatory meeting is scheduled for Tuesday at 6 PM.",TimeAgo="4 hours ago",Unread=true,Category="clubs"},
      new Notification{Title="Your club request for 'Astronomy Club' is approved",Message="Faculty Advisor Dr. Iyer signed your proposal.",TimeAgo="Yesterday",Category="clubs"},
      new Notification{Title="RSVP Deadline Approaching: Fine Arts Gala",Message="Only 12 hours left to confirm your attendance.",TimeAgo="Yesterday",Category="events"},
      new Notification{Title="Profile security update successful",Message="Your login password was updated.",TimeAgo="4 days ago",Category="system"},
      new Notification{Title="Green Earth Club: Weekend tree planting drive",Message="Meet at the main campus parking lot by 9 AM.",TimeAgo="1 week ago",Category="events"});
    var sa = SeedAnns(); var sc = SeedAClubs(); var se = SeedAEvents(); sa.ForEach(x => x.Id = 0); sc.ForEach(x => x.Id = 0); se.ForEach(x => x.Id = 0);
    d.Anns.AddRange(sa); d.AClubs.AddRange(sc); d.AEvents.AddRange(se);
            d.SaveChanges();
        }
    }
}
