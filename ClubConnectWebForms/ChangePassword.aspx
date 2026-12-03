<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/ChangePassword"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }

    public IActionResult OnPost()
    {
        return Redirect("/Profile");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Change Password";
     %>

<h2>Change Password</h2>

<p class="mu">
    Update your account password regularly to keep your student dashboard
    and personal records secure.
</p>

<form class="form narrow" method="post" runat="server" novalidate="novalidate" style="margin-top: 24px">

    <h3 class="c" style="margin-top: 0">Update Password</h3>

    <p class="mu c">
        Please enter your current password to verify identity,
        then choose a strong new one.
    </p>

    <label>
        Current Password
        <asp:TextBox ID="f_current" runat="server" TextMode="Password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_current" ErrorMessage="Current password is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <label>
        New Password
        <asp:TextBox ID="f_new" runat="server" TextMode="Password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_new" ErrorMessage="New password is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_new" ValidationExpression="^.{8,}$" ErrorMessage="Password must be at least 8 characters" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <label>
        Confirm New Password
        <asp:TextBox ID="f_confirm" runat="server" TextMode="Password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_confirm" ErrorMessage="Please confirm the new password" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:CompareValidator runat="server" ControlToValidate="f_confirm" ControlToCompare="f_new" Operator="Equal" Type="String" ErrorMessage="Passwords do not match" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <div class="row">
        <a class="btn o full" href="/Profile">Cancel</a>

        <button class="btn full" type="submit">
            Update Password
        </button>
    </div>

</form>
</asp:Content>
