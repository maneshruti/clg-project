using System;
using System.Web;
using System.Web.UI;

namespace Kidstoystore
{
    public partial class Ordersuccess : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Clear cart after successful order
                Session["Cart"] = null;
            }
        }

        protected void btnViewOrder_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/OrderDetails.aspx");
        }

        protected void btnContinue_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Default.aspx");
        }
    }
}