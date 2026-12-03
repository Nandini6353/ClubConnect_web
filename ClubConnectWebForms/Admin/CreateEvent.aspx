<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/CreateEvent"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    protected void Page_Load(object sender, EventArgs ev)
    {
        if (IsPostBack) return;
        var rid = RouteData.Values["id"]?.ToString();
        var e = Db.AEvents.FirstOrDefault(x => x.Id.ToString() == rid) ?? new AEvent();
        f_title.Text = e.Title;
        f_desc.Text = e.Desc;
        f_date.Text = e.Date;
        f_time.Text = e.Time;
        f_venue.Text = e.Venue;
    }

    public IActionResult OnPost(int? id)
    {
        var f = FormValues;

        var e = id == null
            ? new AEvent
            {
                Status = f["act"] == "draft" ? "Draft" : "Active"
            }
            : Db.AEvents.First(x => x.Id == id);

        e.Title = f["title"].ToString();
        e.Type = f["type"].ToString();
        e.Club = f["club"].ToString();
        e.Desc = f["desc"].ToString();
        e.Date = f["date"].ToString();
        e.Time = f["time"].ToString();
        e.Venue = f["venue"].ToString();
        e.Fee = f["fee"].ToString();
        e.Deadline = f["deadline"].ToString();
        e.Tags = f["tags"].ToString();

        int.TryParse(f["max"], out var m);
        e.Max = m;

        Db.SaveEvent(e);

        return Redirect("/Admin/Events");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% 
    

    var rid = RouteData.Values["id"]?.ToString();

    var e = Db.AEvents.FirstOrDefault(x => x.Id.ToString() == rid)
        ?? new AEvent();

    ViewData["Title"] = rid == null
        ? "Create New Event"
        : "Edit Event"; %>

<h2><%: ViewData["Title"] %></h2>

<form class="form" method="post" runat="server" novalidate="novalidate">
    <b>Event Basic Details</b>

    <label>
        Event Title *
        <asp:TextBox ID="f_title" runat="server" placeholder="e.g. Winter Carnival 2026" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_title" ErrorMessage="Event title is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <div class="f2">
        <label>
            Event Type *
            <select name="type">
                <% foreach (var o in new[]
                {
                    "Hackathon",
                    "Tournament",
                    "Workshop",
                    "Exhibition",
                    "Seminar",
                    "Cultural Performance"
                }) { %><option <%= (e.Type == o) ? "selected=\"selected\"" : "" %>><%: o %></option><% } %>
            </select>
        </label>

        <label>
            Organizing Club *
            <select name="club">
                <% foreach (var c in Db.Clubs) { %><option <%= (e.Club == c.Name) ? "selected=\"selected\"" : "" %>>
                        <%: c.Name %>
                    </option><% } %>
            </select>
        </label>
    </div>

    <label>
        Description *
        <asp:TextBox ID="f_desc" runat="server" TextMode="MultiLine" Rows="3" CssClass="ta" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_desc" ErrorMessage="Description is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <div class="f2">
        <label>
            Event Date *
            <asp:TextBox ID="f_date" runat="server" TextMode="Date" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_date" ErrorMessage="Event date is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label>
            Time *
            <asp:TextBox ID="f_time" runat="server" TextMode="Time" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_time" ErrorMessage="Event time is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>
    </div>

    <label>
        Venue Location *
        <asp:TextBox ID="f_venue" runat="server" placeholder="Enter exact campus venue or room location" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_venue" ErrorMessage="Venue is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
    </label>

    <b>Participation &amp; Limits</b>

    <div class="f2">
        <label>
            Max Participants
            <input type="number"
                   name="max"
                   value="<%: e.Max %>">
        </label>

        <label>
            Registration Fee
            <input name="fee" value="<%: e.Fee %>">
        </label>

        <label>
            Deadline to Register
            <input type="date"
                   name="deadline"
                   value="<%: e.Deadline %>">
        </label>

        <label>
            Categorization Tags
            <input name="tags"
                   value="<%: e.Tags %>"
                   placeholder="coding, networking">
        </label>
    </div>

    <div style="text-align:right">
        <a class="btn o" href="/Admin/Events">
            Cancel &amp; Back
        </a>

        <% if (rid == null) { %><button class="btn o" name="act" value="draft">
                Save as Draft
            </button><button class="btn" name="act" value="publish">
                Create Event &amp; Publish
            </button><% } %><% else { %><button class="btn">Save Changes</button><% } %>
    </div>
</form>
</asp:Content>
