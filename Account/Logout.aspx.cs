using System;
using System.Web;
using System.Web.UI;

namespace StudentManagementWeb.Account
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();

            Response.Redirect("~/Account/Login.aspx", false);

            Context.ApplicationInstance.CompleteRequest();
        }
    }
}