using System;
using System.Web.UI;

namespace Kidstoystore.Account
{
    public partial class cart : Page
    {
        decimal price1 = 500;
        decimal price2 = 1200;
        decimal delivery = 50;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Session["qty1"] = 1;
                Session["qty2"] = 1;
                UpdateCart();
            }
        }

        protected void btnPlus1_Click(object sender, EventArgs e)
        {
            Session["qty1"] = Convert.ToInt32(Session["qty1"]) + 1;
            UpdateCart();
        }

        protected void btnMinus1_Click(object sender, EventArgs e)
        {
            int qty = Convert.ToInt32(Session["qty1"]);
            if (qty > 1) qty--;
            Session["qty1"] = qty;
            UpdateCart();
        }

        protected void btnRemove1_Click(object sender, EventArgs e)
        {
            Session["qty1"] = 0;
            UpdateCart();
        }

        protected void btnPlus2_Click(object sender, EventArgs e)
        {
            Session["qty2"] = Convert.ToInt32(Session["qty2"]) + 1;
            UpdateCart();
        }

        protected void btnMinus2_Click(object sender, EventArgs e)
        {
            int qty = Convert.ToInt32(Session["qty2"]);
            if (qty > 1) qty--;
            Session["qty2"] = qty;
            UpdateCart();
        }

        protected void btnRemove2_Click(object sender, EventArgs e)
        {
            Session["qty2"] = 0;
            UpdateCart();
        }

        private void UpdateCart()
        {
            int qty1 = Convert.ToInt32(Session["qty1"]);
            int qty2 = Convert.ToInt32(Session["qty2"]);

            lblQty1.Text = qty1.ToString();
            lblQty2.Text = qty2.ToString();

            decimal subtotal = (qty1 * price1) + (qty2 * price2);
            decimal total = subtotal > 0 ? subtotal + delivery : 0;

            lblSubtotal.Text = subtotal.ToString();
            lblTotal.Text = total.ToString();
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            if (Convert.ToDecimal(lblTotal.Text) > 0)
            {
                Response.Redirect("Address.aspx");
            }
        }
    }
}