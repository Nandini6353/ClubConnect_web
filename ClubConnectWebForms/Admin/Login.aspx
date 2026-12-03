<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Login"; } }
    public override string ForcedLayout { get { return ""; } }

    public IActionResult OnPost()
    {
        Response.Cookies.Append("cc_role", "admin");
        return Redirect("/Admin/Index");
    }

</script>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Admin Portal</title>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet" href="/css/site.css?v=2">
</head>

<body class="adm">
    <form class="form c" method="post" runat="server" novalidate="novalidate">
        <div class="logo" style="justify-content:center">
            <i>▣</i>Club<b>Connect</b>
        </div>

        <h2>Admin Portal</h2>
        <p class="mu">Sign in to manage Club Connect</p>

        <label style="text-align:left">
            Admin Email
            <asp:TextBox ID="f_email" runat="server" TextMode="Email" placeholder="admin@university.ac.in" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_email" ErrorMessage="Email is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_email" ValidationExpression="^[\w.+\-]+@[\w\-]+(\.[\w\-]+)+$" ErrorMessage="Enter a valid email address" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label style="text-align:left">
            Password
            <asp:TextBox ID="f_password" runat="server" TextMode="Password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_password" ErrorMessage="Password is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <button class="btn full">Sign In</button>
    </form>
</body>
</html>
