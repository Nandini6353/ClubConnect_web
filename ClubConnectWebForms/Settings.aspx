<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Settings"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Settings";
    

    var a = new[]
    {
        (
            "Email Notifications",
            "Receive summary digests of active announcements and weekly calendar schedules.",
            true
        ),
        (
            "Push Notifications",
            "Real-time alerts in dashboard topbar for new messages or comments.",
            true
        ),
        (
            "Club Updates",
            "Get notified when club admins post administrative requests or policy amendments.",
            false
        ),
        (
            "Event Reminders",
            "Automatic warnings 1 hour and 24 hours prior to subscribed events starting.",
            true
        )
    };

    var b = new[]
    {
        (
            "Show Profile to Other Students",
            "Allows campus mates to find your profile details and direct message link.",
            true
        ),
        (
            "Show My Clubs",
            "Publish joined clubs badges list publicly on your student index details card.",
            true
        )
    }; %>

<h2>Settings &amp; Preferences</h2>

<p class="mu">
    Manage notification schedules, profile privacy visibility levels, and
    customize your portal look.
</p>

<div class="card body">
    <b>Notification Preferences</b>

    <% foreach (var (t, d, on) in a) { %><div class="row li">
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

<div class="card body">
    <b>Privacy &amp; Visibility Settings</b>

    <% foreach (var (t, d, on) in b) { %><div class="row li">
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

<div class="card body">
    <b>Account Management</b>

    <div class="row li">
        <div>
            <b>Deactivate Account Temporarily</b>
            <small>Hide your public records from search.</small>
        </div>

        <a class="red" href="#">Deactivate Account</a>
    </div>

    <div class="row li">
        <div>
            <b class="red">Permanently Delete Account</b>
            <small>
                Irreversible action. All memberships and tokens will expire.
            </small>
        </div>

        <a class="red" href="#">Delete Account</a>
    </div>
</div>
</asp:Content>
