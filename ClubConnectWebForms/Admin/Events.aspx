<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Events"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    public IActionResult OnPostDelete(int id)
    {
        Db.Remove<AEvent>(id);

        return RedirectToPage();
    }

    public IActionResult OnPostStatus(int id, string to)
    {
        Db.Mutate<AEvent>(id, z => z.Status = to);

        return RedirectToPage();
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Manage Events";
    
     %>

<div class="row">
    <h2>
        Events Directory
        <span class="pill"><%: Db.AEvents.Count %> Scheduled</span>
    </h2>

    <a class="btn" href="/Admin/CreateEvent">+ Create Event</a>
</div>

<div class="chips">
    <button class="chip on" data-tag="all">All</button>
    <button class="chip" data-tag="active">Active</button>
    <button class="chip" data-tag="draft">Draft</button>
    <button class="chip" data-tag="completed">Completed</button>
</div>

<input class="in"
       data-search="tr.fi"
       placeholder="Search by event title, organizer club, or venue...">

<div class="card tbl">
    <table>
        <tr>
            <th>Event Details</th>
            <th>Organizer Club</th>
            <th>Date &amp; Time</th>
            <th>Venue</th>
            <th>Registrations</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>

        <% foreach (var e in Db.AEvents) { %><tr class="fi" data-tags="<%: e.Status.ToLower() %>">
                <td>
                    <b><%: e.Title %></b>
                    <small><%: e.Type %></small>
                </td>

                <td><%: e.Club %></td>

                <td>
                    <%: DateTime.TryParse(e.Date, out var d)
                        ? d.ToString("MMM dd, yyyy").ToUpper()
                        : e.Date %>

                    <small>
                        <%: DateTime.TryParse(e.Time, out var t)
                            ? t.ToString("h:mm tt")
                            : e.Time %>
                    </small>
                </td>

                <td><%: e.Venue %></td>

                <td><%: e.Regs %> participants</td>

                <td>
                    <span class="<%: e.Status == "Active"
                                                  ? "ok2"
                                                  : e.Status == "Draft"
                                                      ? "pill g"
                                                      : "pill" %>">
                        <%: e.Status %>
                    </span>
                </td>

                <td class="act">
                    <a class="pill g"
                       href="/Admin/CreateEvent/<%: e.Id %>">
                        Edit
                    </a>

                    <form action="?handler=Status&amp;id=<%: e.Id %>&amp;to=<%: e.Status == "Active" ? "Completed" : "Active" %>" method="post">

                        <button class="pill <%: e.Status == "Active" ? "am" : "ok2" %>">
                            <%: e.Status == "Draft"
                                ? "Publish"
                                : e.Status == "Active"
                                    ? "Complete"
                                    : "Reopen" %>
                        </button>
                    </form>

                    <form action="?handler=Delete&amp;id=<%: e.Id %>" method="post"
                          onsubmit="return confirm('Delete this event?')">

                        <button class="pill r">Delete</button>
                    </form>
                </td>
            </tr><% } %>
    </table>
</div>

<p id="none" class="c mu" style="display:none">
    No events found.
</p>
</asp:Content>
