<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Logout"; } }
    public override string ForcedLayout { get { return "_Layout"; } }

    public void OnGet()
    {
        Response.Cookies.Delete("cc_role");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Logged out";
     %>

<section class="wrap sec">

    <div class="form narrow c">

        <h2>You've been logged out</h2>

        <p class="mu">
            Thank you for using Club Connect. We have securely
            terminated your session to ensure your student profile
            details stay private.
        </p>

        <a class="btn" href="/Login">Login Again</a>
        <a class="btn o" href="/">Go to Home</a>

    </div>

</section>
</asp:Content>
