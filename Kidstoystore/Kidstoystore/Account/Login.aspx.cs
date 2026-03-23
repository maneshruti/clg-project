using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Kidstoystore.Account
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["KidsToysDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT COUNT(*) FROM Users WHERE Username=@Username AND Password=@Password";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());
                con.Open();

                int count = (int)cmd.ExecuteScalar();

                if (count > 0)
                {
                    // Login Success
                    Session["Username"] = txtUsername.Text;

                    Response.Redirect("~/Default.aspx"); // or Home page
                }
                else
                {
                    // Login Failed
                    ClientScript.RegisterStartupScript(this.GetType(),
                        "alert", "alert('Invalid Username or Password');", true);
                }
            }
        }
    }
}