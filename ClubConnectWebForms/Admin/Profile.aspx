<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Profile"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Admin Profile";
    
    

    var a = Db.Admin; %>

<div class="side-card row">
    <div>
        <h2 style="margin:0"><%: a.Name %></h2>
        <small style="color:#a9b6e0">Super Administrator</small>
    </div>

    <div>
        <a class="btn o" href="/Admin/ChangePassword">
            Change Password
        </a>

        <a class="btn" href="/Admin/EditProfile">
            Edit Account Info
        </a>
    </div>
</div>

<br>

<div class="grid2">
    <div class="card body">
        <b>Personal &amp; Department Information</b>

        <small>OFFICIAL EMAIL ADDRESS</small>
        <b><%: a.Email %></b>

        <small>PHONE</small>
        <b><%: a.Phone %></b>

        <small>ASSIGNED FACULTY OFFICE</small>
        <b><%: a.Office %></b>

        <small>SECURITY AUTHORIZATION LEVEL</small>
        <b class="bl">Level 5 Super-User</b>
    </div>

    <div class="card body">
        <b>Recent Admin Activity</b>

        <p>
            Approved annual budget allocation for Robotics Club
            <small>Today, 10:42 AM</small>
        </p>

        <p>
            Dispatched emergency server maintenance alert
            <small>Today, 08:15 AM</small>
        </p>

        <p>
            Updated max registration limit for Tech Hackathon
            <small>Yesterday</small>
        </p>
    </div>
</div>
</asp:Content>
