using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Kidstoystore
{
    public partial class Category : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["KidsToysDB"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategory();
            }
        }

        void LoadCategory()
        {
            SqlCommand cmd = new SqlCommand("select * from Category", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            RepeaterCategory.DataSource = dt;
            RepeaterCategory.DataBind();
        }
    }
}