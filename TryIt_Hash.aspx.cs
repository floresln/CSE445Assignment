using HashUtils;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment5PersonAWeb
{
    public partial class TryIt_Hash : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnHash_Click(object sender, EventArgs e)
        {
            string input = txtInput.Text.Trim();

            if (string.IsNullOrEmpty(input) )
            {
                lblResult.Text = "Please enter text first.";
                return;
            }

            string hashed = PasswordHasher.ComputeHash(input);

            lblResult.Text = "Hash: " + hashed; 
        }
    }
}