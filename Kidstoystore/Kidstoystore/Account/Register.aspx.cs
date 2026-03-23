using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;     
using System.Data.SqlClient;       
using System.Web.UI;

namespace Kidstoystore.Account
{
    public partial class Register : Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Check Terms & Conditions
            if (!chkTerms.Checked)
            {
                ClientScript.RegisterStartupScript(this.GetType(),
                    "alert", "alert('Please accept terms & conditions');", true);
                return;
            }

            // Check Password Match
            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                ClientScript.RegisterStartupScript(this.GetType(),
                    "alert", "alert('Passwords do not match');", true);
                return;
            }

            string cs = ConfigurationManager.ConnectionStrings["KidsToysDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "INSERT INTO Users (Username, Email, Password) VALUES (@Username, @Email, @Password)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Username", txtUsername.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            ClientScript.RegisterStartupScript(this.GetType(),
                "alert", "alert('Registration Successful!'); window.location='Login.aspx';", true);
        }
    }
}