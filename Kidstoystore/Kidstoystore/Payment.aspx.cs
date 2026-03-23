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
    public partial class Payment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
            // Validation
            if (txtCardNumber.Text == "" || txtExpiry.Text == "" || txtCVV.Text == "" ||
                txtFirstName.Text == "" || txtLastName.Text == "" ||
                txtEmail.Text == "" || txtPhone.Text == "")
            {
                Response.Write("<script>alert('Please fill all fields');</script>");
                return;
            }

            string cs = ConfigurationManager.ConnectionStrings["KidsToysDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "INSERT INTO Payments " +
                               "(CardNumber, ExpiryDate, CVV, FirstName, LastName, Email, Phone) " +
                               "VALUES (@CardNumber, @ExpiryDate, @CVV, @FirstName, @LastName, @Email, @Phone)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@CardNumber", txtCardNumber.Text);
                cmd.Parameters.AddWithValue("@ExpiryDate", txtExpiry.Text);
                cmd.Parameters.AddWithValue("@CVV", txtCVV.Text);
                cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text);
                cmd.Parameters.AddWithValue("@LastName", txtLastName.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            Response.Write("<script>alert('Payment Successful 💜');</script>");

            // Clear fields
            txtCardNumber.Text = "";
            txtExpiry.Text = "";
            txtCVV.Text = "";
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
        }
    }
}