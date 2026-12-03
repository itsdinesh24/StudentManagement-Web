using System;
using System.Web;
using System.Web.UI;

namespace StudentManagementWeb.Helpers
{
    public class AuthenticatedPage : Page
    {
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);

            // PREVENT BROWSER CACHE
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.UtcNow.AddMinutes(-1));

            // CHECK LOGIN SESSION
            if (Session["Username"] == null)
            {
                Response.Redirect(
                    ResolveUrl("~/Account/Login.aspx"),
                    false);

                Context.ApplicationInstance.CompleteRequest();
            }
        }
    }
}