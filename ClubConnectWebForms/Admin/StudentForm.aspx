<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/StudentForm"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    protected void Page_Load(object sender, EventArgs ev)
    {
        if (IsPostBack) return;
        var rid = RouteData.Values["id"]?.ToString();
        var st = Db.Students.FirstOrDefault(x => x.Id.ToString() == rid) ?? new Student();
        f_name.Text = st.Name;
        f_sid.Text = st.Sid;
        f_email.Text = st.Email;
        f_phone.Text = st.Phone;
    }

    public IActionResult OnPost(int? id)
    {
        var f = FormValues;

        var s = id == null
            ? new Student()
            : Db.Students.First(x => x.Id == id);

        s.Name = f["name"].ToString();
        s.Sid = f["sid"].ToString();
        s.Email = f["email"].ToString();
        s.Phone = f["phone"].ToString();
        s.Dept = f["dept"].ToString();
        s.Year = f["year"].ToString();

        try
        {
            Db.SaveStudent(s);
        }
        catch
        {
            return Redirect("/Admin/Students");
        }

        return Redirect("/Admin/Students");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% 
    

    var rid = RouteData.Values["id"]?.ToString();

    var st = Db.Students.FirstOrDefault(x => x.Id.ToString() == rid)
        ?? new Student();

    ViewData["Title"] = rid == null
        ? "Add Student"
        : "Edit Student"; %>

<h2><%: ViewData["Title"] %></h2>

<form class="form" method="post" runat="server" novalidate="novalidate">
    <div class="f2">
        <label>
            Full Name
            <asp:TextBox ID="f_name" runat="server" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_name" ErrorMessage="Full name is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label>
            Student ID
            <asp:TextBox ID="f_sid" runat="server" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_sid" ErrorMessage="Student ID is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label>
            Email
            <asp:TextBox ID="f_email" runat="server" TextMode="Email" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_email" ErrorMessage="Email is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_email" ValidationExpression="^[\w.+\-]+@[\w\-]+(\.[\w\-]+)+$" ErrorMessage="Enter a valid email address" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label>
            Phone
            <asp:TextBox ID="f_phone" runat="server" placeholder="+91 98765 43210" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_phone" ValidationExpression="^(\+91[\s\-]?)?[6-9]\d{4}[\s\-]?\d{5}$" ErrorMessage="Enter a valid 10-digit Indian mobile number" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label>
            Department
            <input name="dept"
                   value="<%: st.Dept %>">
        </label>

        <label>
            Year of Study
            <select name="year">
                <% foreach (var y in new[] { "1st", "2nd", "3rd", "4th" }) { %><option <%= (st.Year == y) ? "selected=\"selected\"" : "" %>>
                        <%: y %>
                    </option><% } %>
            </select>
        </label>
    </div>

    <div style="text-align:right">
        <a class="btn o" href="/Admin/Students">
            Cancel
        </a>

        <button class="btn">Save Student</button>
    </div>
</form>
</asp:Content>
