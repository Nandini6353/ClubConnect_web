<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/ClubDetails"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% int.TryParse(Request.Q("id"), out var i);

    var c = Db.Clubs.ElementAtOrDefault(i) ?? Db.Clubs[0];

    ViewData["Title"] = c.Name;

    var space = Request.Q("space") == "1" || c.Next != "";
    var role = Request.Cookie("cc_role");

    var evs = Db.Events
        .Where(e => e.By.StartsWith(c.Name.Split(' ')[0]))
        .ToList();

    var mem = new[]
    {
        ("Siddharth Sen", "President"),
        ("Ananya Iyer", "Vice President"),
        ("Rohan Kapoor", "Secretary"),
        ("Priya Patel", "Member"),
        ("Dev Shah", "Member"),
        ("Krish Gayakwad", "Member"),
        ("Neel Panchasara", "Member"),
        ("Sakshi Thakkar", "Member")
    }; %>

<!-- Hero Section -->
<section class="hero"
         style="background:linear-gradient(#1b2a4ed9,#1b2a4ed9),url(/images/club-<%: Array.IndexOf(Db.Clubs, c) %>.jpg) center/cover">

    <div class="wrap row">
        <div>
            <h1>
                <%: c.Name %>
                <span class="pill"><%: c.Cat %></span>
            </h1>

            <p>
                Exploring ideas, building skills and growing together on campus.
            </p>
        </div>

        <% if (!space) { %><a class="btn" href="<%: role == null ? "/Login" : "#" %>">
                Join Club
            </a><% } %>
    </div>
</section>

<!-- Main Content -->
<section class="wrap sec">

    <!-- Navigation Tabs -->
    <div class="chips">
        <button class="chip on" data-pane="p1">About</button>
        <button class="chip" data-pane="p2">Members (<%: c.Members %>)</button>
        <button class="chip" data-pane="p3">Events</button>
        <button class="chip" data-pane="p4">Gallery</button>
    </div>

    <!-- About Tab -->
    <div class="pane" id="p1">

        <div class="two"
             style="align-items:start;grid-template-columns:2fr 1fr">

            <div>
                <h3 style="margin-top:0">Mission &amp; Objectives</h3>

                <p>
                    <%: c.Name %> builds hands-on skills through campus projects,
                    regular sessions and inter-college contests, for beginners
                    and seniors alike.
                </p>

                <h3>What We Do</h3>

                <ul>
                    <li>Weekly sessions and workshops</li>
                    <li>Inter-college competitions</li>
                    <li>Mentorship circles for juniors</li>
                </ul>

                <!-- Meeting Schedule -->
                <div class="card body">
                    <b>Meeting Schedule</b>
                    <small>
                        Every Wednesday at 6:00 PM and Saturday at 2:00 PM,
                        Lab 404, Tech Wing.
                    </small>
                </div>

                <!-- Club Leadership -->
                <h3>Club Leadership</h3>

                <div class="grid3">
                    <% foreach (var m in mem.Take(3)) { %><div class="card body">
                            <b><%: m.Item1 %></b>
                            <small><%: m.Item2 %></small>
                        </div><% } %>
                </div>
            </div>

            <!-- Quick Information -->
            <div class="card body">
                <b>Quick Info</b>

                <small>FOUNDED</small>
                <b>September 2021</b>

                <small>ACTIVE MEMBERS</small>
                <b><%: c.Members %> Students</b>

                <small>CATEGORY</small>
                <b><%: c.Cat %></b>

                <small>MEETING LOCATION</small>
                <b>Lab 404, Tech Wing</b>

                <small>EMAIL</small>
                <b>club@university.ac.in</b>
            </div>

        </div>
    </div>

    <!-- Members Tab -->
    <div class="pane" id="p2" hidden>

        <h3 style="margin-top:0">Members</h3>

        <div class="grid3">
            <% foreach (var m in mem) { %><div class="card body">
                    <b><%: m.Item1 %></b>
                    <small><%: m.Item2 %></small>
                </div><% } %>
        </div>

        <p class="mu">
            Showing <%: mem.Length %> of <%: c.Members %> members.
        </p>
    </div>

    <!-- Events Tab -->
    <div class="pane" id="p3" hidden>

        <h3 style="margin-top:0">Club Events</h3>

        <% if (evs.Count == 0) { %><p class="mu">No events scheduled yet.</p><% } %>

        <div class="grid2">
            <% foreach (var e in evs) { %><div class="card ev">

                    <div class="img"
                         style="--h:<%: e.Title.Length * 7 %>;<%: Db.EvImg(e) %>">
                    </div>

                    <div class="body">
                        <small class="pu"><%: e.Date %></small>

                        <b>
                            <a href="/EventDetails"><%: e.Title %></a>
                        </b>

                        <small><%: e.Venue %></small>
                    </div>

                </div><% } %>
        </div>
    </div>

    <!-- Gallery Tab -->
    <div class="pane" id="p4" hidden>

        <h3 style="margin-top:0">Gallery</h3>

        <div class="gal">
            <% for (var k = 0; k < 6; k++) { %><div class="img"
                     style="height:120px;--h:<%: c.Name.Length * 9 + k * 40 %>">
                </div><% } %>
        </div>
    </div>

</section>
</asp:Content>
