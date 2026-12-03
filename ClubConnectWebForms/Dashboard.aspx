<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Dashboard"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Dashboard";
     %>

<div class="banner">
    <h2>Welcome Back, Radhika! 👋</h2>
    <p>
        Your club events are picking up this week. You have 3 upcoming
        club meetings and 2 pending registration approvals.
    </p>
</div>

<div class="grid4 st">

    <div class="card body">
        <small>My Clubs</small>
        <b><%: Db.Joined.Length %> Joined</b>
    </div>

    <div class="card body">
        <small>Upcoming Events</small>
        <b>3 Scheduled</b>
    </div>

    <div class="card body">
        <small>Pending Requests</small>
        <b>2 Open</b>
    </div>

    <div class="card body">
        <small>Notifications</small>
        <b>8 Unread</b>
    </div>

</div>

<div class="row">
    <h3>My Active Clubs</h3>
    <a class="bl" href="/MyClubs">View All</a>
</div>

<div class="grid3">

    <% foreach (var c in Db.Joined.Take(3)) { %><div class="card body">
            <b><%: c.Name %></b>
            <small class="pill"><%: c.Role %></small>
            <small>Next: <%: c.Next %></small>
        </div><% } %>

</div>

<div class="row">
    <h3>Upcoming Events</h3>
    <a class="bl" href="/Events">Calendar View</a>
</div>

<div class="grid3">

    <% foreach (var e in Db.Events.Take(3)) { %><div class="card ev">

            <div class="img"
                 style="--h:<%: e.Title.Length * 7 %>; <%: Db.EvImg(e) %>">
            </div>

            <div class="body">
                <small class="pu"><%: e.Date %></small>
                <b><%: e.Title %></b>
                <small><%: e.Venue %></small>
            </div>

        </div><% } %>

</div>
</asp:Content>
