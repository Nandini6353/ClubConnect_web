<%@ Page Language="C#" Inherits="ClubConnect.BasePage" ValidateRequest="false" %>
<script runat="server">
    public override string PageKey { get { return "/Admin/Notifications"; } }
    public override string ForcedLayout { get { return "_AppLayout"; } }
    public override string ForcedArea { get { return "admin"; } }

    public IActionResult OnPost()
    {
        return Redirect("/Admin/Notifications");
    }

</script>
<asp:Content ContentPlaceHolderID="Body" runat="server">
<% ViewData["Title"] = "Dispatch Notification";
    
     %>

<h2>Dispatch System Notification</h2>

<div class="grid2">
    <form class="form" method="post" runat="server" novalidate="novalidate">
        <b>Notification Specifications</b>

        <label>
            Short Notification Header *
            <asp:TextBox ID="f_header" runat="server" placeholder="e.g. Club Application Approved!" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_header" ErrorMessage="Notification header is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <label>
            Detailed Message Content *
            <asp:TextBox ID="f_message" runat="server" TextMode="MultiLine" Rows="4" CssClass="ta" placeholder="Keep it concise so it is easy to read on mobile lockscreens." />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="f_message" ErrorMessage="Message content is required" Display="Dynamic" CssClass="err" SetFocusOnError="true" />
        </label>

        <div class="f2">
            <label>
                Alert Category Type *
                <select>
                    <option>System Alert / General</option>
                    <option>Club Update</option>
                    <option>Event</option>
                </select>
            </label>

            <label>
                Dispatch Priority *
                <select>
                    <option>Normal / Medium</option>
                    <option>High</option>
                    <option>Urgent</option>
                </select>
            </label>
        </div>

        <a class="btn o" href="#">Save as Draft</a>

        <button class="btn">Send Alert Now</button>
    </form>

    <div class="side-card" style="align-self:start">
        <small style="color:#a9b6e0">
            LIVE NOTIFICATION PREVIEW
        </small>

        <b>Club Application Approved!</b>

        <p>
            Enter the full alert details here. Keep it concise so it is easy
            to read on mobile lockscreens and web drawers.
        </p>
    </div>
</div>
</asp:Content>
