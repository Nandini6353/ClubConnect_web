<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/RequestClub"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }

    public IActionResult OnPost()
    {
        return Redirect("/MyClubs");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Request New Club";
     %>

<h2>Request New Club</h2>

<p class="mu">
    Submit a proposal. The faculty advisor and Dean's office will review it.
</p>

<form class="form" method="post" runat="server" novalidate="novalidate">

    <label>
        Club Name
        <asp:TextBox ID="f_club" runat="server" placeholder="e.g. Astronomy Club" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_club" ErrorMessage="Club name is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <div class="f2">

        <label>
            Category
            <select>
                <option>Technical</option>
                <option>Sports</option>
                <option>Cultural &amp; Arts</option>
                <option>Social Work</option>
                <option>Media &amp; Press</option>
            </select>
        </label>

        <label>
            Faculty Advisor
            <input placeholder="e.g. Dr. Arvind Joshi" />
        </label>

    </div>

    <label>
        Why do you want to start this club?

        <asp:TextBox ID="f_reason" runat="server" TextMode="MultiLine" Rows="4" CssClass="ta" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_reason" ErrorMessage="Please tell us why you want to start this club" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <div style="text-align:right">

        <a class="btn o" href="/MyClubs">Cancel</a>

        <button class="btn">Submit Request</button>

    </div>

</form>
</asp:Content>
