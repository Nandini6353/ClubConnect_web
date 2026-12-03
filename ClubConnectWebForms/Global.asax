<%@ Application Language="C#" %>
<script runat="server">
    void Application_Start(object sender, EventArgs e)
    {
        ClubConnect.Db.Init();   // creates ClubConnectDb + tables + sample data if missing
        ClubConnect.RouteConfig.Register(System.Web.Routing.RouteTable.Routes);
    }
</script>
