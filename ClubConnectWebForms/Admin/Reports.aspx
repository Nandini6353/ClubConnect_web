<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Reports"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Reports & Analytics";
    
     %>

<div class="row">
    <h2>Extracurricular Engagement Metrics</h2>

    <span class="pill g">
        Academic Term: Fall 2026
    </span>
</div>

<div class="grid4 st">
    <div class="card body">
        <small>Student Sign-ups</small>
        <b>5,247</b>
        <small>94% growth term-over-term</small>
    </div>

    <div class="card body">
        <small>Active Campus Clubs</small>
        <b>156</b>
        <small>4 proposals under review</small>
    </div>

    <div class="card body">
        <small>Total Registrations</small>
        <b>12,450</b>
        <small>Cumulative tournament entries</small>
    </div>

    <div class="card body">
        <small>Awards Handed Out</small>
        <b>52</b>
        <small>Annual merit certificates</small>
    </div>
</div>
</asp:Content>
