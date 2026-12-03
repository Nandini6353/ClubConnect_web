<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Login"; } }
    public override string ForcedLayout { get { return "_Layout"; } }

    protected void Page_Load(object sender, EventArgs ev)
    {
        f_password.Attributes["placeholder"] = "\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022";
    }

    public IActionResult OnPost()
    {
        Response.Cookies.Append("cc_role", "student");

        return Redirect("/Dashboard");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Login";
     %>

<section class="wrap sec two">

    <div class="side-card">

        <h2>Unlock Extracurricular Growth</h2>

        <p>
            Join our active portal of 5,000+ university students
            coordinating tournaments, technical projects, and
            creative art communities.
        </p>

        <div class="img"
             style="height:200px;--h:120;--im:url(/images/login.jpg) center/cover">
        </div>

    </div>

    <form class="form" method="post" runat="server" novalidate="novalidate">

        <h2>Welcome Back</h2>

        <p class="mu">
            Sign in to manage your campus club involvements.
        </p>

        <label>
            Email / Username
            <asp:TextBox ID="f_email" runat="server" TextMode="Email" placeholder="yourname@university.ac.in" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_email" ErrorMessage="Email is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_email" ValidationExpression="^[\w.+\-]+@[\w\-]+(\.[\w\-]+)+$" ErrorMessage="Enter a valid email address" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label>
            Password
            <asp:TextBox ID="f_password" runat="server" TextMode="Password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_password" ErrorMessage="Password is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <div class="row">

            <label class="ck">
                <input type="checkbox" checked />
                Remember me
            </label>

            <a class="bl" href="/Forgot">Forgot Password?</a>

        </div>

        <button class="btn full">Sign In</button>

        <p class="c mu">
            Don't have an account?
            <a class="bl" href="/Register">Register</a>
        </p>

    </form>

</section>
</asp:Content>
