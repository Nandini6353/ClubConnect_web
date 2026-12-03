<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/AddClub"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    protected void Page_Load(object sender, EventArgs ev)
    {
        if (IsPostBack) return;
        var rid = RouteData.Values["id"]?.ToString();
        var c = Db.AClubs.FirstOrDefault(x => x.Id.ToString() == rid) ?? new AClub { Status = "Pending" };
        f_name.Text = c.Name;
    }

    public IActionResult OnPost(int? id)
    {
        var f = FormValues;

        var c = id == null
            ? new AClub
            {
                Created = DateTime.Now.ToString("MMM dd, yyyy")
            }
            : Db.AClubs.First(x => x.Id == id);

        c.Name = f["name"].ToString();
        c.Cat = f["cat"].ToString();
        c.President = f["president"].ToString();
        c.Desc = f["desc"].ToString();
        c.Mission = f["mission"].ToString();
        c.Day = f["day"].ToString();
        c.Time = f["time"].ToString();
        c.Loc = f["loc"].ToString();
        c.Advisor = f["advisor"].ToString();
        c.Tags = f["tags"].ToString();
        c.Status = f["status"].ToString();

        int.TryParse(f["max"], out var m);
        c.Max = m;

        Db.SaveClub(c);

        return Redirect("/Admin/Clubs");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% 
    

    var rid = RouteData.Values["id"]?.ToString();

    var c = Db.AClubs.FirstOrDefault(x => x.Id.ToString() == rid)
        ?? new AClub { Status = "Pending" };

    ViewData["Title"] = rid == null
        ? "Add New Club"
        : "Edit Club";

    var ta = "width:100%;border:1px solid var(--ln);background:var(--bg);border-radius:8px;padding:10px;font:13px Inter,sans-serif"; %>

<small>
    Manage Clubs &gt;
    <span class="bl"><%: ViewData["Title"] %></span>
</small>

<h2><%: ViewData["Title"] %></h2>

<form class="form" method="post" runat="server" novalidate="novalidate">
    <div class="f2">
        <label>
            Club Name
            <asp:TextBox ID="f_name" runat="server" placeholder="e.g. Artificial Intelligence Association" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_name" ErrorMessage="Club name is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label>
            President
            <input name="president"
                   value="<%: c.President %>"
                   placeholder="e.g. Rahul Verma">
        </label>

        <label>
            Category
            <select name="cat">
                <% foreach (var o in new[]
                {
                    "Technical",
                    "Sports",
                    "Cultural & Arts",
                    "Cultural",
                    "Social Service",
                    "Arts & Media",
                    "Media & Press"
                }) { %><option <%= (c.Cat == o) ? "selected=\"selected\"" : "" %>><%: o %></option><% } %>
            </select>
        </label>

        <label>
            Faculty Advisor
            <input name="advisor" value="<%: c.Advisor %>">
        </label>
    </div>

    <label>
        Description
        <textarea name="desc" rows="3" style="<%: ta %>"><%: c.Desc %></textarea>
    </label>

    <label>
        Mission Statement
        <textarea name="mission" rows="2" style="<%: ta %>"><%: c.Mission %></textarea>
    </label>

    <div class="f2">
        <label>
            Meeting Day
            <select name="day">
                <% foreach (var o in new[]
                {
                    "Monday",
                    "Tuesday",
                    "Wednesday",
                    "Thursday",
                    "Friday",
                    "Saturday"
                }) { %><option <%= (c.Day == o) ? "selected=\"selected\"" : "" %>><%: o %></option><% } %>
            </select>
        </label>

        <label>
            Time
            <input type="time" name="time" value="<%: c.Time %>">
        </label>

        <label>
            Location
            <input name="loc" value="<%: c.Loc %>">
        </label>

        <label>
            Maximum Members Limit
            <input type="number" name="max" value="<%: c.Max %>">
        </label>

        <label>
            Activities / Tags
            <input name="tags"
                   value="<%: c.Tags %>"
                   placeholder="Machine Learning, Coding, Hackathons">
        </label>

        <label>
            Status
            <select name="status">
                <% foreach (var o in new[]
                {
                    "Active",
                    "Pending",
                    "Suspended"
                }) { %><option <%= (c.Status == o) ? "selected=\"selected\"" : "" %>><%: o %></option><% } %>
            </select>
        </label>
    </div>

    <div style="text-align:right">
        <a class="btn o" href="/Admin/Clubs">Cancel</a>

        <button class="btn">
            <%: rid == null ? "Create Club" : "Save Changes" %>
        </button>
    </div>
</form>
</asp:Content>
