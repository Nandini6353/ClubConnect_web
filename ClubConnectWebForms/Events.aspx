<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Events"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Events";

    var tabs = new[]
    {
        ("all", "All Events"),
        ("upcoming", "Upcoming"),
        ("past", "Past Events"),
        ("workshops", "Workshops"),
        ("competitions", "Competitions"),
        ("cultural", "Cultural Performances")
    }; %>

<section class="wrap sec">

    <div class="row">

        <div>
            <small class="bl">CALENDAR</small>
            <h2>Events &amp; Activities</h2>
        </div>

        <input class="in"
               data-search=".fi"
               placeholder="Search events by keyword..." />

    </div>

    <div class="chips">

        <% foreach (var (k, t) in tabs) { %><button class="chip <%: k == "all" ? "on" : "" %>"
                    data-tag="<%: k %>">
                <%: t %>
            </button><% } %>

    </div>

    <div class="two"
         style="grid-template-columns:2fr 1fr;align-items:start">

        <div>

            <div class="grid2">

                <% foreach (var e in Db.Events) { %><div class="card ev fi"
                         data-date="<%: e.Iso %>"
                         data-tags="<%: e.Past ? "past" : "upcoming" %>|<%: e.Type %>">

                        <div class="img"
                             style="--h:<%: e.Title.Length * 7 %>;<%: Db.EvImg(e) %>">
                        </div>

                        <div class="body">

                            <small class="pu"><%: e.Date %></small>

                            <b>
                                <a href="/EventDetails"><%: e.Title %></a>
                            </b>

                            <small>by <%: e.By %></small>
                            <small><%: e.Venue %></small>

                        </div>

                    </div><% } %>

            </div>

            <p id="none"
               class="c mu"
               style="display:none">
                No events found. Try another tab, date or keyword.
            </p>

        </div>

        <div class="card body" id="cal"></div>

    </div>

</section>
</asp:Content>
