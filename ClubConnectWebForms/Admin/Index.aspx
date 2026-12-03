<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Index"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Admin Dashboard";
    
     %>

<div class="banner">
    <h2>Welcome Back, Dr. Sharma! 👋</h2>
</div>

<div class="grid4 st">
    <div class="card body">
        <small>Total Students</small>
        <b><%: Db.Students.Count %></b>
    </div>

    <div class="card body">
        <small>Active Clubs</small>
        <b>156</b>
    </div>

    <div class="card body">
        <small>Pending Requests</small>
        <b><%: Db.Requests.Count(r => r.Status == "pending") %></b>
    </div>

    <div class="card body">
        <small>Upcoming Events</small>
        <b>18</b>
    </div>
</div>

<div class="card body">
    <b>Recent Activity</b>

    <p>Robotics Club registration proposal approved</p>
    <p>Faculty Advisor signed off on Spring Tournaments</p>
    <p>Hackathon event logistics updated by admin</p>
</div>
</asp:Content>
