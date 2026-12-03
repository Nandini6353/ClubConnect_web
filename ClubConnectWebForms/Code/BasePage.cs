using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
using System.Runtime.ExceptionServices;
using System.Web;
using System.Web.UI;

namespace ClubConnect
{
    // Same role as Razor's IActionResult (only redirects are used by the pages)
    public class IActionResult { public string Url; }

    // Razor-style ViewData: missing keys return null
    public class ViewDataDict : Dictionary<string, object>
    {
        public new object this[string key]
        {
            get { object v; return TryGetValue(key, out v) ? v : null; }
            set { base[key] = value; }
        }
    }

    public static class WebExt
    {
        public static string Cookie(this HttpRequest r, string name) { var c = r.Cookies[name]; return c == null ? null : c.Value; }
        public static string Q(this HttpRequest r, string name) { return r.QueryString[name] ?? ""; }
        public static void Append(this HttpCookieCollection c, string name, string value) { c.Add(new HttpCookie(name, value) { Path = "/" }); }
        public static void Delete(this HttpCookieCollection c, string name) { c.Add(new HttpCookie(name, "") { Path = "/", Expires = DateTime.Now.AddDays(-1) }); }
    }

    // Base class of every .aspx page: gives the Razor-Pages-like behaviour
    // (ViewData, layout selection, OnGet/OnPost/OnPostXxx handlers, Redirect helpers)
    public class BasePage : Page
    {
        public ViewDataDict ViewData = new ViewDataDict();

        public virtual string PageKey { get { return ""; } }
        public virtual string ForcedLayout { get { return null; } }   // "_Layout", "_AppLayout" or "" (no layout)
        public virtual string ForcedArea { get { return null; } }

        protected IActionResult Redirect(string url) { return new IActionResult { Url = url }; }
        protected IActionResult RedirectToPage() { return new IActionResult { Url = Request.Url.AbsolutePath }; }

        // Form values keyed by the original field name (server controls post as ctl00$Body$f_name -> "name")
        public System.Collections.Specialized.NameValueCollection FormValues
        {
            get
            {
                var nv = new System.Collections.Specialized.NameValueCollection();
                foreach (string k in Request.Form.AllKeys)
                {
                    if (k == null || k.StartsWith("__")) continue;
                    string n = k;
                    int i = n.LastIndexOf('$');
                    if (i >= 0) n = n.Substring(i + 1);
                    if (n.StartsWith("f_")) n = n.Substring(2);
                    nv[n] = Request.Form[k];
                }
                return nv;
            }
        }

        protected override void OnPreInit(EventArgs e)
        {
            base.OnPreInit(e);
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
            string role = Request.Cookie("cc_role");
            string layout = ForcedLayout ?? (role == null ? "_Layout" : "_AppLayout");
            if (layout == "_Layout") MasterPageFile = "~/Site.master";
            else if (layout == "_AppLayout") MasterPageFile = "~/App.master";
            ViewData["Area"] = ForcedArea ?? (role == "admin" ? "admin" : null);
        }

        protected override void OnLoad(EventArgs e)
        {
            base.OnLoad(e);
            // ASP.NET validators (RequiredFieldValidator etc.): run them server-side before the POST handler
            if (Request.HttpMethod == "POST" && Validators.Count > 0)
            {
                Validate();
                if (!IsValid) return;
            }
            string verb = Request.HttpMethod == "POST" ? "OnPost" : "OnGet";
            string handler = Request.QueryString["handler"];
            MethodInfo mi = GetType().GetMethod(verb + handler, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
            if (mi == null) return;
            var ps = mi.GetParameters();
            var args = new object[ps.Length];
            for (int i = 0; i < ps.Length; i++)
            {
                string name = ps[i].Name;
                object raw = RouteData.Values[name];
                string s = raw != null ? raw.ToString() : (Request.QueryString[name] ?? Request.Form[name]);
                Type t = Nullable.GetUnderlyingType(ps[i].ParameterType) ?? ps[i].ParameterType;
                if (string.IsNullOrEmpty(s)) args[i] = t.IsValueType && Nullable.GetUnderlyingType(ps[i].ParameterType) == null ? Activator.CreateInstance(t) : null;
                else args[i] = Convert.ChangeType(s, t);
            }
            object res;
            try { res = mi.Invoke(this, args); }
            catch (TargetInvocationException ex) { ExceptionDispatchInfo.Capture(ex.InnerException).Throw(); return; }
            var ar = res as IActionResult;
            if (ar != null && ar.Url != null) Response.Redirect(ar.Url, true);
        }

        // the master pages put ~~TITLE~~ in <title>; the real title is only known after the page body ran
        protected override void Render(HtmlTextWriter writer)
        {
            var sb = new StringWriter();
            using (var hw = new HtmlTextWriter(sb)) base.Render(hw);
            object title = ViewData["Title"];
            writer.Write(sb.ToString().Replace("~~TITLE~~", HttpUtility.HtmlEncode(title == null ? "" : title.ToString())));
        }
    }

    public static class RouteConfig
    {
        public static void Register(System.Web.Routing.RouteCollection routes)
        {
            Map(routes, "", "~/Index.aspx");
            Map(routes, "Admin", "~/Admin/Index.aspx");
            foreach (var line in Pages)
            {
                var parts = line.Split('|');
                string p = parts[0];
                if (parts.Length > 1) Map(routes, p + "/{id}", "~/" + p + ".aspx", true);
                Map(routes, p, "~/" + p + ".aspx");
            }
        }

        static void Map(System.Web.Routing.RouteCollection routes, string url, string file, bool numericId = false)
        {
            var cons = numericId ? new System.Web.Routing.RouteValueDictionary { { "id", @"\d+" } } : null;
            routes.MapPageRoute("r_" + url + (numericId ? "_id" : ""), url, file, false, null, cons);
        }

        // page (|id = optional numeric {id} route segment)
        static readonly string[] Pages = {
            "About",
            "Admin/AddClub|id",
            "Admin/AnnouncementForm|id",
            "Admin/Announcements",
            "Admin/ChangePassword",
            "Admin/Clubs",
            "Admin/CreateEvent|id",
            "Admin/Database",
            "Admin/EditProfile",
            "Admin/Events",
            "Admin/Index",
            "Admin/Login",
            "Admin/Notifications",
            "Admin/Profile",
            "Admin/Reports",
            "Admin/Requests",
            "Admin/Settings",
            "Admin/StudentForm|id",
            "Admin/Students",
            "ChangePassword",
            "ClubDetails",
            "Clubs",
            "Contact",
            "Dashboard",
            "EditProfile",
            "EventDetails",
            "Events",
            "Forgot",
            "Index",
            "Login",
            "Logout",
            "MyClubs",
            "NotificationHistory",
            "Notifications",
            "Profile",
            "Register",
            "RequestClub",
            "Search",
            "Settings"
        };
    }
}
