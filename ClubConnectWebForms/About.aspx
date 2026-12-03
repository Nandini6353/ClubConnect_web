<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/About"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "About"; %>

<!-- Hero Section -->
<section class="hero">
    <div class="wrap two">
        <div>
            <small class="bl">OUR MISSION &amp; VISION</small>
            <h1>About Club Connect</h1>
            <p>
                Club Connect is a platform designed to help students discover
                college clubs, join activities, register for events, and stay
                updated with the latest announcements. It brings all club-related
                information together in one convenient place.
            </p>
        </div>

        <div class="img"
             style="height:220px; --h:200; --im:url('/images/about.jpg') center/cover">
        </div>
    </div>
</section>

<!-- Mission, Vision and Values Section -->
<section class="wrap sec">
    <div class="grid3">

        <div class="card body">
            <b>Our Mission</b>
            <p>
                To connect students with college clubs and activities,
                encourage participation, and create opportunities for
                learning, teamwork, and personal growth.
            </p>
        </div>

        <div class="card body">
            <b>Our Vision</b>
            <p>
                To create a connected campus where every student can
                explore their interests, discover new opportunities,
                and actively participate in college life.
            </p>
        </div>

        <div class="card body">
            <b>Our Values</b>
            <p>
                Collaboration, creativity, inclusivity, transparency,
                and student engagement are the core values that guide
                Club Connect.
            </p>
        </div>

    </div>
</section>
</asp:Content>
