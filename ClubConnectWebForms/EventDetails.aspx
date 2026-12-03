<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/EventDetails"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Annual Tech Hackathon 2026";

    var ag = new[]
    {
        (
            "Day 1 — 09:00 AM",
            "Registrations & Team Formations",
            "Collect access badges, hardware kits, and join the networking session."
        ),
        (
            "Day 1 — 11:30 AM",
            "The Briefing & Hack Kickoff",
            "Announcement of problem statement variables and operational restrictions."
        ),
        (
            "Day 2 — 02:00 PM",
            "Mid-way Mentorship Review",
            "Industry architects review codebase and hardware alignments."
        ),
        (
            "Day 3 — 12:00 PM",
            "Hacking Stops & Pitch Deck Demos",
            "Each group receives 5 minutes to showcase their solution to judges."
        )
    }; %>

<section class="hero"
         style="background:linear-gradient(#1b2a4ed9,#1b2a4ed9),url(/images/event-0.jpg) center/cover">

    <div class="wrap">

        <span class="pill"
              style="background:var(--pu);color:#fff">
            ANNUAL FLAGSHIP COMPETITION
        </span>

        <h1>Annual Tech Hackathon 2026</h1>

        <p>
            March 20-22, 2026 · Starts at 9:00 AM ·
            Main Seminar Hall &amp; Lab 404
        </p>

    </div>
</section>

<section class="wrap sec">

    <div class="two"
         style="align-items:start;grid-template-columns:2fr 1fr">

        <div>

            <h3 style="margin-top:0">About the Hackathon</h3>

            <p>
                Join us for 48 hours of pure creation, coding, and
                problem-solving. Teams of up to 4 members. Complete
                hardware access, high-speed campus servers, and
                mentorship from industry leads. Cash prizes for the
                top three groups.
            </p>

            <h3>Agenda &amp; Timeline</h3>

            <% foreach (var (t, h, d) in ag) { %><div class="ag">

                    <span><%: t %></span>

                    <div>
                        <b><%: h %></b>
                        <small><%: d %></small>
                    </div>

                </div><% } %>

            <h3>Judges &amp; Speakers</h3>

            <div class="grid3">

                <div class="card body c">
                    <img class="av"
                         src="/images/judges/0.jpg"
                         alt="Dr. Meera Nair" />

                    <b>Dr. Meera Nair</b>
                    <small>AI Ethicist, CoreTech</small>
                </div>

                <div class="card body c">
                    <img class="av"
                         src="/images/judges/1.jpg"
                         alt="Sanjay Mehta" />

                    <b>Sanjay Mehta</b>
                    <small>Software Architect, Velo</small>
                </div>

                <div class="card body c">
                    <img class="av"
                         src="/images/judges/2.jpg"
                         alt="Kavya Reddy" />

                    <b>Kavya Reddy</b>
                    <small>Systems Engineer, CloudLab</small>
                </div>

            </div>

        </div>

        <div>

            <div class="card body">

                <b>Event Information</b>

                <small>AVAILABLE SEATS</small>
                <b>120 Attendees max</b>

                <small>REGISTRATION FEE</small>
                <b>Free for all students</b>

                <small>ORGANIZER</small>
                <b>Robotics &amp; AI Club</b>

                <small>DEADLINE TO APPLY</small>
                <b>March 18, 2026</b>

            </div>

            <br />

            <div class="side-card c">

                <b>Participate in Hackathon</b>

                <p>
                    Secure your workspace, hardware kits, and meals.
                </p>

                <a class="btn full" href="/Login">
                    Register Now
                </a>

            </div>

        </div>

    </div>

</section>
</asp:Content>
