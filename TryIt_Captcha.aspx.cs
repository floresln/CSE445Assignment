using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment5PersonAWeb
{
    public partial class TryIt_Captcha : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCheck_Click(object sender, EventArgs e)
        {
            if (Captcha1.IsValid())
            {
                lblResult.Text = "Captcha correct!";
            }

            else
            {
                lblResult.Text = "";
            }
        }
    }
}