<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Students"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    public IActionResult OnPostToggle(int id)
    {
        Db.ToggleStudent(id);
        return RedirectToPage();
    }

    public IActionResult OnPostDelete(int id)
    {
        Db.DeleteStudent(id);
        return RedirectToPage();
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Manage Students";
    
     %>

<div class="row">
    <h2>
        Manage Students
        <span class="pill"><%: Db.Students.Count %> Total</span>
    </h2>

    <a class="btn" href="/Admin/StudentForm">
        + Add Student
    </a>
</div>

<input class="in"
       data-search="tr.fi"
       placeholder="Search by name, student ID, email..."
       style="margin-top:12px">

<div class="card tbl">
    <table>
        <tr>
            <th>Name</th>
            <th>Student ID</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Department</th>
            <th>Year</th>
            <th>Clubs</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>

        <% foreach (var x in Db.Students) { %><tr class="fi">
                <td>
                    <b><%: x.Name %></b>
                </td>

                <td><%: x.Sid %></td>
                <td><%: x.Email %></td>
                <td><%: x.Phone %></td>
                <td><%: x.Dept %></td>
                <td><%: x.Year %></td>
                <td><%: x.Clubs %></td>

                <td>
                    <span class="<%: x.Active ? "ok2" : "pill g" %>">
                        <%: x.Active ? "Active" : "Suspended" %>
                    </span>
                </td>

                <td class="act">
                    <a class="pill g" href="/Admin/StudentForm/<%: x.Id %>">
                        Edit
                    </a>

                    <form action="?handler=Toggle&amp;id=<%: x.Id %>" method="post">

                        <button class="pill <%: x.Active ? "r" : "ok2" %>">
                            <%: x.Active ? "Suspend" : "Activate" %>
                        </button>
                    </form>

                    <form action="?handler=Delete&amp;id=<%: x.Id %>" method="post"
                          onsubmit="return confirm('Delete this student?')">

                        <button class="pill r">
                            Delete
                        </button>
                    </form>
                </td>
            </tr><% } %>
    </table>
</div>
</asp:Content>
