<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/EditProfile"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Edit Profile";
     %>

<h2>Edit Profile</h2>

<p class="mu">
    Keep your contact details, department records, and social handles updated.
</p>

<form class="form" method="get" action="/Profile">

    <div class="f2">

        <label>
            Full Name
            <input value="Radhika Mehta" />
        </label>

        <label>
            Email Address (Locked)
            <input value="radhika.mehta@univ.ac.in" disabled />
        </label>

        <label>
            Phone Number
            <input value="+91 98250 47213" />
        </label>

        <label>
            Student ID (Locked)
            <input value="CC-2024-998" disabled />
        </label>

        <label>
            Department
            <select>
                <option>Faculty of Engineering &amp; CS</option>
            </select>
        </label>

        <label>
            Current Academic Year
            <select>
                <option>1st</option>
                <option>2nd</option>
                <option selected>3rd</option>
                <option>4th</option>
            </select>
        </label>

    </div>

    <label>
        Short Biography
        <textarea style="width:100%;border:1px solid var(--ln);background:var(--bg);border-radius:8px;padding:10px;font:13px Inter"
                  rows="3">Third-year Computer Science student passionate about AI and system architecture.</textarea>
    </label>

    <b>Professional &amp; Social Links</b>

    <div class="f2">

        <label>
            LinkedIn Profile
            <input placeholder="https://linkedin.com/in/..." />
        </label>

        <label>
            GitHub Profile
            <input placeholder="https://github.com/..." />
        </label>

    </div>

    <div style="text-align:right">
        <a class="btn o" href="/Profile">Cancel</a>

        <button class="btn">Save Changes</button>
    </div>

</form>
</asp:Content>
