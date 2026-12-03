<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Clubs"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    public IActionResult OnPostDelete(int id)
    {
        Db.Remove<AClub>(id);

        return RedirectToPage();
    }

    public IActionResult OnPostStatus(int id, string to)
    {
        Db.Mutate<AClub>(id, z => z.Status = to);

        return RedirectToPage();
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Manage Clubs";
    
     %>

<div class="row">
    <h2>
        Manage Clubs
        <span class="pill"><%: Db.AClubs.Count %> Clubs</span>
    </h2>

    <a class="btn" href="/Admin/AddClub">+ Add New Club</a>
</div>

<input class="in"
       data-search="tr.fi"
       placeholder="Search by club name, president, category..."
       style="margin-top:12px">

<div class="card tbl">
    <table>
        <tr>
            <th>Club Name</th>
            <th>Category</th>
            <th>President</th>
            <th>Members</th>
            <th>Created</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>

        <% foreach (var c in Db.AClubs) { %><tr class="fi">
                <td>
                    <b><%: c.Name %></b>
                </td>

                <td><%: c.Cat %></td>

                <td><%: c.President %></td>

                <td><%: c.Members %></td>

                <td><%: c.Created %></td>

                <td>
                    <span class="<%: c.Status == "Active"
                                                  ? "ok2"
                                                  : c.Status == "Pending"
                                                      ? "pill am"
                                                      : "pill r" %>">
                        <%: c.Status %>
                    </span>
                </td>

                <td class="act">
                    <a class="pill"
                       href="/ClubDetails?id=<%: Math.Max(0, Array.FindIndex(Db.Clubs, x => x.Name.StartsWith(c.Name.Split(' ')[0]))) %>">
                        View
                    </a>

                    <a class="pill g"
                       href="/Admin/AddClub/<%: c.Id %>">
                        Edit
                    </a>

                    <form action="?handler=Status&amp;id=<%: c.Id %>&amp;to=<%: c.Status == "Active" ? "Suspended" : "Active" %>" method="post">

                        <button class="pill <%: c.Status == "Active" ? "am" : "ok2" %>">
                            <%: c.Status == "Active"
                                ? "Suspend"
                                : c.Status == "Pending"
                                    ? "Approve"
                                    : "Activate" %>
                        </button>
                    </form>

                    <form action="?handler=Delete&amp;id=<%: c.Id %>" method="post"
                          onsubmit="return confirm('Delete this club?')">

                        <button class="pill r">Delete</button>
                    </form>
                </td>
            </tr><% } %>
    </table>
</div>
</asp:Content>
