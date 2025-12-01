//Creates the Captcha which limits automatic submissions 

using System;
using System.CodeDom.Compiler;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment5PersonAWeb
{
    public partial class Captcha : System.Web.UI.UserControl
    {
        private const string CaptchaSessionKey = "CaptchCode";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GenerateCode();
            }
        }

        private void GenerateCode()
        {
            var rand = new Random();
            const string chars = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"; //Omits I,1, 0, O for lack of confusion
            char[] code = new char[5]; //limits to 5 characters 

            for (int i = 0; i < code.Length; i++)
            {
                code[i] = chars[rand.Next(chars.Length)];
            }

            string codeStr = new string(code);
            Session[CaptchaSessionKey] = codeStr;

            lblCode.Text = codeStr;
            lblError.Text = "";
            txtUserInput.Text = "";
        }

        protected void btnRefresh_Click(object sender, EventArgs e) // behavior for a button to generate new captcha 
        {
            GenerateCode();

        }

        public bool IsValid() //ensures that the captcha matches the user's input
        {
            string expected = Session[CaptchaSessionKey] as string;
            string entered = txtUserInput.Text.Trim();

            bool ok = !string.IsNullOrEmpty(expected) &&
                       string.Equals(expected, entered, StringComparison.OrdinalIgnoreCase);

            if (!ok)
            {
                lblError.Text = "Captcha incorrect. Please try again.";
                
            }

            else
            {
                lblError.Text = "";
            }

            return ok;
        }
    }
}