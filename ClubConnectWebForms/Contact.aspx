<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Contact"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Contact"; %>

<!-- Hero Section -->
<section class="hero">

    <div class="wrap two">

        <div>
            <h1>Contact Our Team</h1>

            <p>
                Have questions about club registration, event management,
                or system access? Reach out to the Student Steering
                Committee for quick support.
            </p>
        </div>

        <!-- Contact Image -->
        <div class="img"
             style="height:220px; --h:30; --im:url(/images/contact.jpg) center/cover">
        </div>

    </div>

</section>

<!-- Contact Information Section -->
<section class="wrap sec">

    <div class="grid3">

        <!-- Address Card -->
        <div class="card body">

            <small class="bl">ADDRESS</small>

            <b>Our Location</b>

            <p>
                Student Center, Level 3<br>
                Campus Annex, Suite 305<br>
                Rajkot, Gujarat 360005
            </p>

        </div>

        <!-- Email Card -->
        <div class="card body">

            <small class="pu">EMAIL</small>

            <b>Email Support</b>

            <p>
                support@clubconnect.ac.in<br>
                admin@clubconnect.ac.in
            </p>

        </div>

        <!-- Phone Card -->
        <div class="card body">

            <small>PHONE</small>

            <b>Hotline Phone</b>

            <p>
                +91 281 234 5678<br>
                Mon-Sat, 9AM - 5PM
            </p>

        </div>

    </div>

</section>
</asp:Content>
