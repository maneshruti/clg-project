using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Kidstoystore
{
    public partial class Products : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["KidsToysDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
            }
        }

        private void LoadProducts()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Products", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptProducts.DataSource = dt;
                rptProducts.DataBind();
            }
        }

        protected void rptProducts_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                int productId = Convert.ToInt32(e.CommandArgument);

                // Save ProductID in Session (temporary cart)
                Session["ProductID"] = productId;

                Response.Redirect("Cart.aspx");
            }
        }
    }
}