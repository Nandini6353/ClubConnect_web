<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Index"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Home"; %>

<section class="hero">

    <div class="wrap two">

        <div>
            <h1>Discover. Connect. Grow.</h1>

            <p>
                Join over 50+ student-led campus clubs, coordinate exciting
                projects, participate in competitions, and shape your own
                community at university.
            </p>

            <a class="btn" href="/Clubs">Browse Clubs</a>
            <a class="btn dk" href="/Events">Upcoming Events</a>
        </div>

        <div class="img"
             style="height:240px;--h:150;--im:url(/images/home.jpg) center/cover">
        </div>

    </div>

</section>

<section class="wrap sec">

    <h2 class="c">Featured Student Clubs</h2>

    <div class="grid4">

        <% foreach (var c in Db.Clubs.Take(4)) { %><div class="card">

                <div class="img"
                     style="--h:<%: c.Name.Length * 9 %>;<%: Db.ClubImg(c) %>">
                </div>

                <div class="body">

                    <b><%: c.Name %></b>
                    <small><%: c.Cat %></small>

                    <div class="row">
                        <span><%: c.Members %> members</span>
                        <a class="pill" href="/Login">Join</a>
                    </div>

                </div>

            </div><% } %>

    </div>

</section>

<section class="alt">

    <div class="wrap sec">

        <h2 class="c">Upcoming Events</h2>

        <div class="grid3">

            <% foreach (var e in Db.Events.Take(3)) { %><div class="card ev">

                    <div class="img"
                         style="--h:<%: e.Title.Length * 7 %>;<%: Db.EvImg(e) %>">
                    </div>

                    <div class="body">

                        <small class="pu"><%: e.Date %></small>
                        <b><%: e.Title %></b>
                        <small>by <%: e.By %></small>
                        <small><%: e.Venue %></small>

                    </div>

                </div><% } %>

        </div>

    </div>

</section>

<section class="stats">

    <div class="wrap grid4">

        <div>
            <b>200+</b>
            Registered Clubs
        </div>

        <div>
            <b>5,000+</b>
            Active Members
        </div>

        <div>
            <b>100+</b>
            Annual Events
        </div>

        <div>
            <b>50+</b>
            Prestigious Awards
        </div>

    </div>

</section>
</asp:Content>
