<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/AnnouncementForm"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    protected void Page_Load(object sender, EventArgs ev)
    {
        if (IsPostBack) return;
        var rid = RouteData.Values["id"]?.ToString();
        var a = Db.Anns.FirstOrDefault(x => x.Id.ToString() == rid) ?? new Ann();
        f_title.Text = a.Title;
        f_body.Text = a.Body;
    }

    public IActionResult OnPost(int? id)
    {
        var f = FormValues;

        var a = id == null
            ? new Ann()
            : Db.Anns.First(x => x.Id == id);

        a.Priority = f["priority"].ToString();
        a.Title = f["title"].ToString();
        a.Body = f["body"].ToString();
        a.Audience = f["audience"].ToString();
        a.Status = f["status"].ToString();
        a.Info = f["info"].ToString();

        Db.SaveAnn(a);

        return Redirect("/Admin/Announcements");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% 
    

    var rid = RouteData.Values["id"]?.ToString();

    var a = Db.Anns.FirstOrDefault(x => x.Id.ToString() == rid)
        ?? new Ann
        {
            Info = "Published on " + DateTime.Now.ToString("MMM d, yyyy")
        };

    ViewData["Title"] = rid == null
        ? "New Announcement"
        : "Edit Announcement"; %>

<h2><%: ViewData["Title"] %></h2>

<form class="form" method="post" runat="server" novalidate="novalidate">
    <label>
        Title
        <asp:TextBox ID="f_title" runat="server" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_title" ErrorMessage="Title is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <label>
        Message
        <asp:TextBox ID="f_body" runat="server" TextMode="MultiLine" Rows="4" CssClass="ta" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_body" ErrorMessage="Message is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <div class="f2">
        <label>
            Priority
            <select name="priority">
                <% foreach (var o in new[]
                {
                    "Urgent Priority",
                    "High Priority",
                    "Normal Priority"
                }) { %><option <%= (a.Priority == o) ? "selected=\"selected\"" : "" %>><%: o %></option><% } %>
            </select>
        </label>

        <label>
            Status
            <select name="status">
                <% foreach (var o in new[]
                {
                    "active",
                    "scheduled",
                    "expired"
                }) { %><option <%= (a.Status == o) ? "selected=\"selected\"" : "" %>><%: o %></option><% } %>
            </select>
        </label>

        <label>
            Target Audience
            <input name="audience"
                   value="<%: a.Audience %>">
        </label>

        <label>
            Date / Validity Note
            <input name="info"
                   value="<%: a.Info %>">
        </label>
    </div>

    <div style="text-align:right">
        <a class="btn o" href="/Admin/Announcements">Cancel</a>

        <button class="btn">Save Announcement</button>
    </div>
</form>
</asp:Content>
