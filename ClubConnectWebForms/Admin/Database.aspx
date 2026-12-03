<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Database"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Database Tables";
    
    

    var sets = new (string, List<object>, Type)[]
    {
        (
            "Clubs",
            Db.Clubs.Cast<object>().ToList(),
            typeof(Club)
        ),
        (
            "Events",
            Db.Events.Cast<object>().ToList(),
            typeof(Evt)
        ),
        (
            "Students",
            Db.Students.Cast<object>().ToList(),
            typeof(Student)
        ),
        (
            "MembershipRequests",
            Db.Requests.Cast<object>().ToList(),
            typeof(Req)
        ),
        (
            "AdminUsers",
            new List<object> { Db.Admin },
            typeof(AdminInfo)
        ),
        (
            "Notifications",
            Db.Notifications.Cast<object>().ToList(),
            typeof(Notification)
        ),
        (
            "Announcements",
            Db.Anns.Cast<object>().ToList(),
            typeof(Ann)
        ),
        (
            "AdminClubs",
            Db.AClubs.Cast<object>().ToList(),
            typeof(AClub)
        ),
        (
            "AdminEvents",
            Db.AEvents.Cast<object>().ToList(),
            typeof(AEvent)
        )
    }; %>

<h2>Database Tables</h2>

<p class="mu">
    Live view of SQL Server LocalDB database
    <code>ClubConnectDb</code>
</p>

<% foreach (var (name, rows, t) in sets) { %><h3>
        <%: name %>
        <span class="pill"><%: rows.Count %> rows</span>
    </h3><div class="card tbl" style="overflow:auto">
        <table>
            <tr>
                <% foreach (var p in t.GetProperties()) { %><th><%: p.Name %></th><% } %>
            </tr>

            <% foreach (var r in rows) { %><tr>
                    <% foreach (var p in t.GetProperties()) { %><td><%: p.GetValue(r) %></td><% } %>
                </tr><% } %>
        </table>
    </div><% } %>
</asp:Content>
