<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Announcements"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    public IActionResult OnPostDelete(int id)
    {
        Db.Remove<Ann>(id);

        return RedirectToPage();
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Announcements";
    
     %>

<div class="row">
    <h2>Campus Announcements</h2>

    <a class="btn" href="/Admin/AnnouncementForm">
        + New Announcement
    </a>
</div>

<div class="chips">
    <button class="chip on" data-tag="all">
        All Announcements
    </button>

    <button class="chip" data-tag="active">
        Active
    </button>

    <button class="chip" data-tag="scheduled">
        Scheduled
    </button>

    <button class="chip" data-tag="expired">
        Expired
    </button>
</div>

<% foreach (var x in Db.Anns) { %><div class="card body fi"
         data-tags="<%: x.Status %>"
         style="margin-bottom:14px">

        <div class="row">
            <div>
                <span class="pill <%: x.Priority.StartsWith("Urgent") ? "r" : x.Priority.StartsWith("High") ? "am" : "" %>">
                    <%: x.Priority %>
                </span>

                <b style="display:inline"><%: x.Title %></b>
            </div>

            <div class="act">
                <a class="pill g" href="/Admin/AnnouncementForm/<%: x.Id %>">
                    Edit
                </a>

                <form action="?handler=Delete&amp;id=<%: x.Id %>" method="post"
                      onsubmit="return confirm('Delete this announcement?')">

                    <button class="pill r">Delete</button>
                </form>
            </div>
        </div>

        <p class="mu"><%: x.Body %></p>

        <div class="row">
            <small>
                Target Audience:
                <b class="bl" style="display:inline"><%: x.Audience %></b>
            </small>

            <small><%: x.Info %></small>
        </div>
    </div><% } %>

<p id="none" class="c mu" style="display:none">
    No announcements in this tab.
</p>
</asp:Content>
