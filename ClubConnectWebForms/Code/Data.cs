using System;
using System.Collections.Generic;
using System.Linq;
namespace ClubConnect {
public class Club { public int Id{get;set;} public string Name{get;set;}=""; public string Cat{get;set;}=""; public int Members{get;set;} public string Role{get;set;}="Member"; public string Next{get;set;}=""; }
public class Evt { public int Id{get;set;} public string Date{get;set;}=""; public string Title{get;set;}=""; public string By{get;set;}=""; public string Venue{get;set;}=""; public string Iso{get;set;}=""; public string Type{get;set;}=""; public bool Past{get;set;} }
public class Student { public int Id{get;set;} public string Name{get;set;}=""; public string Sid{get;set;}=""; public string Email{get;set;}=""; public string Phone{get;set;}=""; public string Dept{get;set;}="Computer Science"; public string Year{get;set;}="1st"; public int Clubs{get;set;} public bool Active{get;set;}=true; }
public class Req { public int Id{get;set;} public string Name{get;set;}=""; public string Sid{get;set;}=""; public string Club{get;set;}=""; public string Date{get;set;}=""; public string Msg{get;set;}=""; public string Status{get;set;}="pending"; }
public class AdminInfo { public int Id{get;set;} public string Name{get;set;}=""; public string Email{get;set;}=""; public string Phone{get;set;}=""; public string Office{get;set;}=""; }
public class Notification { public int Id{get;set;} public string Title{get;set;}=""; public string Message{get;set;}=""; public string TimeAgo{get;set;}=""; public bool Unread{get;set;} public string Category{get;set;}=""; }
public static partial class Db {
  public static Club[] Clubs = Array.Empty<Club>();
  public static Evt[] Events = Array.Empty<Evt>();
  public static List<Student> Students = new List<Student>();
  public static List<Req> Requests = new List<Req>();
  public static AdminInfo Admin = new AdminInfo();
  public static List<Notification> Notifications = new List<Notification>();
  public static List<Ann> Anns = new List<Ann>(); public static List<AClub> AClubs = new List<AClub>(); public static List<AEvent> AEvents = new List<AEvent>();
  public static Club[] Joined => Clubs.Where(c => c.Next != "").ToArray();
  static string Bg(string f) => $"--im:url(/images/{f}.jpg) center/cover;";
  public static string ClubImg(Club c) { var i = Array.IndexOf(Clubs, c); return i >= 0 ? Bg($"club-{i}") : ""; }
  public static string EvImg(Evt e) { var i = Array.IndexOf(Events, e); return i >= 0 && i < 8 ? Bg($"event-{i}") : ""; }
}
}
