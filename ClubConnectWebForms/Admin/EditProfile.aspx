<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/EditProfile"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    protected void Page_Load(object sender, EventArgs ev)
    {
        if (IsPostBack) return;
        var a = Db.Admin;
        f_name.Text = a.Name;
        f_email.Text = a.Email;
        f_phone.Text = a.Phone;
    }

    public IActionResult OnPost()
    {
        var f = FormValues;
        var a = Db.Admin;

        a.Name = f["name"].ToString();
        a.Email = f["email"].ToString();
        a.Phone = f["phone"].ToString();
        a.Office = f["office"].ToString();

        Db.SaveAdmin(a);

        return Redirect("/Admin/Profile");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Edit Admin Profile";
    
    

    var a = Db.Admin; %>

<h2>Edit Account Info</h2>

<form class="form" method="post" runat="server" novalidate="novalidate">
    <div class="f2">
        <label>
            Full Name
            <asp:TextBox ID="f_name" runat="server" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_name" ErrorMessage="Full name is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label>
            Official Email
            <asp:TextBox ID="f_email" runat="server" TextMode="Email" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_email" ErrorMessage="Email is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_email" ValidationExpression="^[\w.+\-]+@[\w\-]+(\.[\w\-]+)+$" ErrorMessage="Enter a valid email address" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label>
            Phone
            <asp:TextBox ID="f_phone" runat="server" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_phone" ValidationExpression="^(\+91[\s\-]?)?[6-9]\d{4}[\s\-]?\d{5}$" ErrorMessage="Enter a valid 10-digit Indian mobile number" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label>
            Faculty Office
            <input name="office"
                   value="<%: a.Office %>">
        </label>
    </div>

    <div style="text-align:right">
        <a class="btn o" href="/Admin/Profile">Cancel</a>

        <button class="btn">Save Changes</button>
    </div>
</form>
</asp:Content>
