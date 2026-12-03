<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Register"; } }
    public override string ForcedLayout { get { return "_Layout"; } }

    protected void TermsValidate(object source, ServerValidateEventArgs args)
    {
        args.IsValid = Request.Form["terms"] != null;
    }

    public IActionResult OnPost()
    {
        var f = FormValues;

        try
        {
            Db.SaveStudent(new Student
            {
                Name = f["name"].ToString(),
                Sid = f["sid"].ToString(),
                Email = f["email"].ToString(),
                Phone = f["phone"].ToString(),
                Dept = f["dept"].ToString(),
                Year = f["year"].ToString()
            });
        }
        catch
        {
        }

        return Redirect("/Login");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Register";
     %>

<section class="wrap sec two">

    <div class="side-card">

        <h2>Connect Instantly</h2>

        <p>
            Create your student account, unlock verified portal access,
            and find your peers across technical, cultural, and sports programs.
        </p>

        <div class="img"
             style="height:200px;--h:230;--im:url(/images/register.jpg) center/cover">
        </div>

    </div>

    <form class="form" method="post" runat="server" novalidate="novalidate">

        <h2>Create Account</h2>

        <p class="mu">
            Sign up to join campus clubs, workshops, and sports championships.
        </p>

        <div class="f2">

            <label>
                Full Name
                <asp:TextBox ID="f_name" runat="server" placeholder="e.g. Priyal Sharma" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_name" ErrorMessage="Full name is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            </label>

            <label>
                Email Address
                <asp:TextBox ID="f_email" runat="server" TextMode="Email" placeholder="yourname@university.ac.in" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_email" ErrorMessage="Email is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_email" ValidationExpression="^[\w.+\-]+@[\w\-]+(\.[\w\-]+)+$" ErrorMessage="Enter a valid email address" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            </label>

            <label>
                Phone Number
                <asp:TextBox ID="f_phone" runat="server" placeholder="+91 98765 43210" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_phone" ValidationExpression="^(\+91[\s\-]?)?[6-9]\d{4}[\s\-]?\d{5}$" ErrorMessage="Enter a valid 10-digit Indian mobile number" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            </label>

            <label>
                Student ID
                <asp:TextBox ID="f_sid" runat="server" placeholder="e.g. STU987654" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_sid" ErrorMessage="Student ID is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            </label>

            <label>
                Department
                <select name="dept">
                    <option>Computer Science</option>
                    <option>Mechanical Eng.</option>
                    <option>Electrical Eng.</option>
                </select>
            </label>

            <label>
                Year of Study
                <select name="year">
                    <option>1st</option>
                    <option selected>2nd</option>
                    <option>3rd</option>
                    <option>4th</option>
                </select>
            </label>

            <label>
                Password
                <asp:TextBox ID="f_password" runat="server" TextMode="Password" placeholder="Min. 8 characters" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_password" ErrorMessage="Password is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="f_password" ValidationExpression="^.{8,}$" ErrorMessage="Password must be at least 8 characters" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            </label>

            <label>
                Confirm Password
                <asp:TextBox ID="f_confirm" runat="server" TextMode="Password" placeholder="Repeat password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_confirm" ErrorMessage="Please confirm the password" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            <asp:CompareValidator runat="server" ControlToValidate="f_confirm" ControlToCompare="f_password" Operator="Equal" Type="String" ErrorMessage="Passwords do not match" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
            </label>

        </div>

        <label class="ck">
            <input type="checkbox" id="terms" name="terms" />
            I agree to the Terms &amp; Conditions and student policy.
        </label>

        <asp:CustomValidator runat="server" ClientValidationFunction="ccTerms" OnServerValidate="TermsValidate" ErrorMessage="Please accept the terms and student policy" Display="Dynamic" CssClass="err" />
        <script>function ccTerms(s, a) { a.IsValid = document.getElementById('terms').checked; }</script>

        <button class="btn full">Create Account</button>

        <p class="c mu">
            Already have an account?
            <a class="bl" href="/Login">Login</a>
        </p>

    </form>

</section>
</asp:Content>
