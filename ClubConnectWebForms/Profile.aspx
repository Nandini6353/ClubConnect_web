<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Profile"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Profile";
     %>

<h2>My Profile</h2>

<p class="mu">
    View and manage your campus-wide extracurricular profile,
    student records, and achievements.
</p>

<div class="card">

    <div class="hd"></div>

    <div class="body row">

        <div>
            <b style="font-size:18px">Radhika</b>

            <small>
                Student ID: CC-2024-998 • Computer Science
            </small>
        </div>

        <div>
            <a class="btn o" href="/ChangePassword">
                Change Password
            </a>

            <a class="btn" href="/EditProfile">
                Edit Profile
            </a>
        </div>

    </div>

</div>

<br />

<div class="grid2">

    <div>

        <div class="card body">

            <b>About Me</b>

            <p class="mu">
                Third-year Computer Science student passionate about
                artificial intelligence, system architecture, and
                tech leadership. President of the Robotics &amp; AI Club.
            </p>

            <div class="row li">
                Email
                <b>radhika.mehta@univ.ac.in</b>
            </div>

            <div class="row li">
                Phone
                <b>+91 98250 47213</b>
            </div>

            <div class="row li">
                Department
                <b>Faculty of Engineering &amp; CS</b>
            </div>

        </div>

        <br />

        <div class="grid2">

            <div class="card body">
                <small>Clubs Joined</small>
                <b style="font-size:24px"><%: Db.Joined.Length %></b>
            </div>

            <div class="card body">
                <small>Events Attended</small>
                <b style="font-size:24px">12</b>
            </div>

        </div>

        <br />

        <div class="card body">

            <b>My Registered Clubs</b>

            <% foreach (var c in Db.Joined.Take(3)) { %><div class="row li">

                    <span><%: c.Name %></span>

                    <span class="pill"><%: c.Role %></span>

                </div><% } %>

        </div>

    </div>

    <div class="card body" style="align-self:start">

        <b>Recent Activity Timeline</b>

        <p>
            Joined Robotics &amp; AI Club
            <small>10m ago</small>
        </p>

        <p>
            RSVP'd to Annual Tech Hackathon 2026
            <small>2h ago</small>
        </p>

        <p>
            Submitted feedback for dark mode
            <small>Yesterday</small>
        </p>

        <p>
            Faculty advisor approved project proposal
            <small>3 days ago</small>
        </p>

    </div>

</div>
</asp:Content>
