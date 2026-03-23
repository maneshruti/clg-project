using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

namespace Kidstoystore
{
    public partial class Trackingorder : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string orderId = Request.QueryString["OrderID"];

                if (!string.IsNullOrEmpty(orderId))
                {
                    LoadOrderStatus(orderId);
                }
            }
        }

        private void LoadOrderStatus(string orderId)
        {
            string cs = ConfigurationManager.ConnectionStrings["KidsToysDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT Status FROM Orders WHERE OrderID = @OrderID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@OrderID", orderId);

                con.Open();
                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    string status = result.ToString();

                    switch (status)
                    {
                        case "Confirmed":
                            progressBar.Style["width"] = "25%";
                            step1.Attributes["class"] += " active";
                            break;

                        case "Shipped":
                            progressBar.Style["width"] = "50%";
                            step1.Attributes["class"] += " active";
                            step2.Attributes["class"] += " active";
                            break;

                        case "OutForDelivery":
                            progressBar.Style["width"] = "75%";
                            step1.Attributes["class"] += " active";
                            step2.Attributes["class"] += " active";
                            step3.Attributes["class"] += " active";
                            break;

                        case "Delivered":
                            progressBar.Style["width"] = "100%";
                            step1.Attributes["class"] += " active";
                            step2.Attributes["class"] += " active";
                            step3.Attributes["class"] += " active";
                            step4.Attributes["class"] += " active";
                            step4.InnerText = "✓";
                            break;
                    }
                }

                con.Close();
            }
        }
    }
}