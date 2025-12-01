using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment5PersonAWeb
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["user"] != null)
                {
                    lblWelcome.Text = "Welcome, " + (string)Session["user"] + " (" + (string)Session["role"] + ")";

                }

                else
                {
                    lblWelcome.Text = "";
                }
            }
        }
    }
}