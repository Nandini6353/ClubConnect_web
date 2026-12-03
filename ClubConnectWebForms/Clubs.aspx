<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Clubs"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Clubs";

    var cats = new[]
    {
        "Sports",
        "Cultural & Arts",
        "Technical",
        "Social Work",
        "Media & Press"
    }; %>

<section class="wrap sec">

    <!-- Page Header -->
    <div class="row">
        <div>
            <small class="bl">DIRECTORATE</small>
            <h2>Explore Campus Clubs</h2>
        </div>

        <input class="in"
               data-search=".fi"
               placeholder="Search clubs by name or tag..." />
    </div>

    <!-- Category Filters -->
    <div class="chips">

        <button class="chip on" data-tag="all">
            All Clubs
        </button>

        <% foreach (var c in cats) { %><button class="chip" data-tag="<%: c %>">
                <%: c %>
            </button><% } %>

    </div>

    <!-- Clubs Grid -->
    <div class="grid3">

        <% foreach (var c in Db.Clubs) { %><% var clubId = Array.IndexOf(Db.Clubs, c); %><div class="card fi" data-tags="<%: c.Cat %>">

                <!-- Club Image -->
                <div class="img"
                     style="--h:<%: c.Name.Length * 9 %>;<%: Db.ClubImg(c) %>">
                </div>

                <!-- Club Information -->
                <div class="body">

                    <b>
                        <a href="/ClubDetails?id=<%: clubId %>">
                            <%: c.Name %>
                        </a>
                    </b>

                    <small><%: c.Cat %></small>

                    <div class="row">

                        <span><%: c.Members %> members</span>

                        <a class="pill"
                           href="/ClubDetails?id=<%: clubId %>">
                            <%: c.Next != "" ? "Joined" : "Join" %>
                        </a>

                    </div>
                </div>

            </div><% } %>

    </div>

    <!-- Empty Search Results -->
    <p id="none"
       class="c mu"
       style="display:none">
        No clubs match your search.
    </p>

</section>
</asp:Content>
