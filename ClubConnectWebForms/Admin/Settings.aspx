<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Settings"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Settings";
    
    

    var r = new[]
    {
        (
            "System Notifications",
            "Push alert events to student dashboard feed.",
            true
        ),
        (
            "Email Alerts",
            "Email administrators whenever a club requests new membership.",
            true
        ),
        (
            "Auto-approve Clubs",
            "Register clubs instantly without dean sign-off.",
            false
        ),
        (
            "Require Admin Approval for Events",
            "All proposed events must review by portal staff.",
            true
        )
    }; %>

<form method="get" action="/Admin/Settings">
    <div class="card body">
        <b>System Settings</b>

        <div class="f2 form"
             style="border:0;box-shadow:none;padding:0;display:block">

            <label>
                Site Name
                <input value="Club Connect">
            </label>

            <label>
                Site Logo
                <input type="file"
                       style="border:0;background:none">
            </label>

            <label>
                Maximum Clubs per Student
                <input type="number" value="5">
            </label>
        </div>

        <div class="row li">
            <div>
                <b>Maintenance Mode</b>
                <small>
                    Prevent users from accessing the frontend portal during updates.
                </small>
            </div>

            <input type="checkbox" class="sw">
        </div>
    </div>

    <br>

    <div class="card body">
        <b>Notification Rules</b>

        <% foreach (var (t, d, on) in r) { %><div class="row li">
                <div>
                    <b><%: t %></b>
                    <small><%: d %></small>
                </div>

                <input type="checkbox"
                       class="sw"
                <%: on ? "checked" : "" %>>
            </div><% } %>
    </div>

    <br>

    <button class="btn">Save Changes</button>
</form>

<p>
    <a class="bl" href="/Admin/ChangePassword">
        Change Password
    </a>
</p>
</asp:Content>
