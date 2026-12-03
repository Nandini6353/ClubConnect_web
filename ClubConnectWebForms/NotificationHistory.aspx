<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/NotificationHistory"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Notification History";
    

    var h = new[]
    {
        (
            "Today",
            "Weekly Assembly Reminder",
            "Debate society mandatory meeting tomorrow. Room 402.",
            "Read"
        ),
        (
            "Today",
            "Equipment request signed",
            "Dr. Mehta signed your robotic servo order sheet.",
            "Read"
        ),
        (
            "Yesterday",
            "Sports Tournament Schedule Update",
            "Match tables for regional soccer qualifiers published.",
            "Archived"
        ),
        (
            "This Week",
            "Hackathon Guidelines Updated",
            "FAQ rules for team formation and cloud credits posted.",
            "Read"
        ),
        (
            "Earlier in February",
            "Welcome package activation",
            "Account setup confirmed.",
            "Archived"
        )
    }; %>

<h2>Notification History</h2>

<p class="mu">
    Browse your past notifications, system alerts, and archived updates.
</p>

<div class="grid2">

    <div>

        <% foreach (var g in h.GroupBy(x => x.Item1)) { %><h3><%: g.Key %></h3><% @foreach (var x in g)
            { %><div class="card body row">

                    <div>
                        <b><%: x.Item2 %></b>
                        <small><%: x.Item3 %></small>
                    </div>

                    <span class="pill g"><%: x.Item4 %></span>

                </div><br /><% } %><% } %>

    </div>

    <div class="card body" style="align-self:start">

        <b>Stats Summary</b>

        <div class="row li">
            Total History Notifications
            <b>156</b>
        </div>

        <div class="row li">
            Unread Alerts
            <b class="bl">8</b>
        </div>

        <div class="row li">
            Total Archived Entries
            <b>42</b>
        </div>

    </div>

</div>
</asp:Content>
