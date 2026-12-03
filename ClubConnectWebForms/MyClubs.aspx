<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/MyClubs"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "My Clubs";
     %>

<div class="row">

    <div>
        <h2>My Clubs</h2>

        <p class="mu">
            Manage and interact with all campus organizations
            you are enrolled in.
        </p>
    </div>

    <input class="in"
           data-search=".fi"
           placeholder="Search your clubs..." />

</div>

<div class="chips">
    <span class="chip on">Joined (<%: Db.Joined.Length %>)</span>
</div>

<div class="grid3">

    <% foreach (var c in Db.Joined) { %><div class="card fi"
             style="cursor:default"
             onclick="location='/ClubDetails?id=<%: Array.IndexOf(Db.Clubs, c) %>&space=1'">

            <div class="img"
                 style="--h:<%: c.Name.Length * 9 %>;<%: Db.ClubImg(c) %>">
            </div>

            <div class="body">

                <b><%: c.Name %></b>

                <small class="pill"><%: c.Role %></small>

                <small><%: c.Members %> active members</small>

                <small>Next: <%: c.Next %></small>

                <a class="btn full"
                   href="/ClubDetails?id=<%: Array.IndexOf(Db.Clubs, c) %>&space=1">
                    Go to Club Space
                </a>

            </div>

        </div><% } %>

</div>

<p id="none"
   class="c mu"
   style="display:none">
    No clubs match your search.
</p>
</asp:Content>
