<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Forgot"; } }
    public override string ForcedLayout { get { return "_Layout"; } }

    public IActionResult OnPost()
    {
        return Redirect("/Forgot?sent=1");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Forgot Password";
     %>

<section class="wrap sec">

    <form class="form narrow" method="post" runat="server" novalidate="novalidate">

        <h2 class="c">Forgot Password?</h2>

        <p class="mu c">
            Enter your registered student email address below and
            we'll send you a secure link to reset your account password.
        </p>

        <label>
            Email Address
            <asp:TextBox ID="f_sent" runat="server" TextMode="Email" placeholder="yourname@university.ac.in" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_sent" ErrorMessage="Email is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_sent" ValidationExpression="^[\w.+\-]+@[\w\-]+(\.[\w\-]+)+$" ErrorMessage="Enter a valid email address" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <button class="btn full">
            Send Reset Link
        </button>

        <p class="c">
            <a href="/Login">Back to Login</a>
        </p>

        <% if ((Request.QueryString["sent"] != null)) { %><div class="ok">
                Reset link sent! Please check your spam folder
                if you don't receive it in 2 minutes.
            </div><% } %>

    </form>

</section>
</asp:Content>
