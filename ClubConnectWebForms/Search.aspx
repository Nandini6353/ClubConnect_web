<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Search"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Search";

    var raw = Request.Q("q").ToString().Trim();
    var q = raw.ToLower();

    var cs = Db.Clubs
        .Where(c =>
            q != "" &&
            (c.Name + " " + c.Cat).ToLower().Contains(q))
        .ToList();

    var es = Db.Events
        .Where(e =>
            q != "" &&
            (e.Title + " " + e.By + " " + e.Venue + " " + e.Type)
                .ToLower()
                .Contains(q))
        .ToList(); %>

<section class="wrap sec">

    <h2>Search results for "<%: raw %>"</h2>

    <% if (cs.Count + es.Count == 0) { %><p class="mu">
            Nothing found. Try a club name, category or event keyword.
        </p><% } %>

    <% if (cs.Count > 0) { %><h3>Clubs</h3><div class="grid3">

            <% foreach (var c in cs) { %><div class="card body">

                    <b>
                        <a href="/ClubDetails?id=<%: Array.IndexOf(Db.Clubs, c) %>">
                            <%: c.Name %>
                        </a>
                    </b>

                    <small><%: c.Cat %> · <%: c.Members %> members</small>

                </div><% } %>

        </div><% } %>

    <% if (es.Count > 0) { %><h3>Events</h3><div class="grid3">

            <% foreach (var e in es) { %><div class="card body">

                    <small class="pu"><%: e.Date %></small>

                    <b>
                        <a href="/EventDetails"><%: e.Title %></a>
                    </b>

                    <small><%: e.Venue %></small>

                </div><% } %>

        </div><% } %>

</section>
</asp:Content>
