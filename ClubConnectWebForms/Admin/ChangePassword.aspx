<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/ChangePassword"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    public IActionResult OnPost()
    {
        return Redirect("/Admin/Profile");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Change Password";
    
     %>

<form class="form narrow"
      method="post"
      runat="server"
      novalidate="novalidate"
      style="margin-top:30px">

    <h2 class="c">Update Your Password</h2>

    <p class="mu c">
        Secure your account with a complex passphrase.
    </p>

    <label>
        Current Password
        <asp:TextBox ID="f_current" runat="server" TextMode="Password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_current" ErrorMessage="Current password is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <label>
        New Password
        <asp:TextBox ID="f_new" runat="server" TextMode="Password" placeholder="Enter new password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_new" ErrorMessage="New password is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_new" ValidationExpression="^.{8,}$" ErrorMessage="Password must be at least 8 characters" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <label>
        Confirm New Password
        <asp:TextBox ID="f_confirm" runat="server" TextMode="Password" placeholder="Repeat new password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_confirm" ErrorMessage="Please confirm the new password" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:CompareValidator runat="server" ControlToValidate="f_confirm" ControlToCompare="f_new" Operator="Equal" Type="String" ErrorMessage="Passwords do not match" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <button class="btn full">Update Password</button>

    <a class="btn o full" href="/Admin/Profile">Cancel</a>
</form>
</asp:Content>
