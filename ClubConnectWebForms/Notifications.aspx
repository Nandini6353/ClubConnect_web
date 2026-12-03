<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %><script runat="server">
    public override string PageKey { get { return "/Notifications"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }</script><asp:Content ContentPlaceHolderID="Body" runat="server"><% ViewData["Title"] = "Notifications";
    

    var n = Db.Notifications
        .Select(x => (
            x.Title,
            x.Message,
            x.TimeAgo,
            x.Unread,
            x.Category
        ))
        .ToArray();

    var tabs = new[]
    {
        ("all", "All Notifications"),
        ("unread", "Unread"),
        ("clubs", "Club Updates"),
        ("events", "Events Calendar"),
        ("system", "System Alerts")
    }; %><div class="row">

    <div>
        <h2>Notifications</h2>

        <p class="mu">
            Stay updated with important announcements, events, and registrations.
        </p>
    </div>

    <div>
        <a class="pill" href="/Notifications">Mark All Read</a>
        <a class="pill r" href="/NotificationHistory">History</a>
    </div></div><div class="chips">

    <% foreach (var (k, t) in tabs) { %><button class="chip <%: k == "all" ? "on" : "" %>"
                data-tag="<%: k %>">
            <%: t %>
        </button><% } %></div><% foreach (var (t, d, w, u, c) in n) { %><div class="card body row fi"
         style="margin-bottom:12px"
         data-tags="<%: u ? "unread|" : "" %><%: c %>">

        <div>
            <b>
                <%: t %>
                <% if (u) { %><span class="dot">●</span><% } %>
            </b>

            <small><%: d %></small>
        </div>

        <small><%: w %></small>

    </div><% } %><p id="none"
   class="mu c"
   style="display:none">
    No notifications in this tab.</p></asp:Content>