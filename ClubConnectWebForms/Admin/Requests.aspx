<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Requests"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    public IActionResult OnPostSet(int id, string to)
    {
        Db.SetRequest(id, to);
        return RedirectToPage();
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Membership Requests";
    
     %>

<h2>
    Membership Requests
    <span class="pill">
        <%: Db.Requests.Count(r => r.Status == "pending") %> Pending
    </span>
</h2>

<div class="chips">
    <button class="chip on" data-tag="pending">
        Pending (<%: Db.Requests.Count(r => r.Status == "pending") %>)
    </button>

    <button class="chip" data-tag="approved">
        Approved
    </button>

    <button class="chip" data-tag="rejected">
        Rejected
    </button>
</div>

<input class="in"
       data-search="tr.fi"
       placeholder="Search requests...">

<div class="card tbl">
    <table>
        <tr>
            <th>Student</th>
            <th>ID</th>
            <th>Club</th>
            <th>Date</th>
            <th>Message</th>
            <th>Actions</th>
        </tr>

        <% foreach (var r in Db.Requests) { %><tr class="fi" data-tags="<%: r.Status %>">
                <td>
                    <b><%: r.Name %></b>
                </td>

                <td><%: r.Sid %></td>

                <td class="bl"><%: r.Club %></td>

                <td><%: r.Date %></td>

                <td><%: r.Msg %></td>

                <td class="act">
                    <% if (r.Status == "pending") { %><form action="?handler=Set&amp;id=<%: r.Id %>&amp;to=approved" method="post">

                            <button class="pill ok2">
                                Approve
                            </button>
                        </form><form action="?handler=Set&amp;id=<%: r.Id %>&amp;to=rejected" method="post">

                            <button class="pill r">
                                Reject
                            </button>
                        </form><% } %><% else { %><span class="pill g">
                            <%: r.Status %>
                        </span><% } %>
                </td>
            </tr><% } %>
    </table>
</div>

<p id="none" class="mu c" style="display:none">
    Nothing here.
</p>
</asp:Content>
