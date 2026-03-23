using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Kidstoystore
{
    public partial class Address : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnPayment_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "INSERT INTO Address (UserID, FirstName, LastName, FullAddress, City, State, ZipCode) " +
                               "VALUES (@UserID, @FirstName, @LastName, @FullAddress, @City, @State, @ZipCode)";

                SqlCommand cmd = new SqlCommand(query, con);

                // If user is logged in and you stored UserID in Session
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
                cmd.Parameters.AddWithValue("@LastName", txtLastName.Text.Trim());
                cmd.Parameters.AddWithValue("@FullAddress", txtAddress.Text.Trim());
                cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                cmd.Parameters.AddWithValue("@State", ddlState.SelectedValue);
                cmd.Parameters.AddWithValue("@ZipCode", txtZip.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            // Redirect to Payment Page
            Response.Redirect("Payment.aspx");
        }
    }
}