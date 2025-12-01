using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using HashUtils;
using System.Xml.Linq;
using System.IO;
using Antlr.Runtime.Tree;

namespace Assignment5PersonAWeb
{
    public partial class Member : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            //clearing any old messages 
            lblRegisterStatus.Text = string.Empty;

            // Reading values from the form 
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;
            string confirm = txtConfirm.Text;
            string email = txtEmail.Text.Trim(); 

            if (string.IsNullOrWhiteSpace(username) || string.IsNullOrWhiteSpace(password))
            {
                lblRegisterStatus.Text = "Username and password are required.";
                return;
             }

            if (password != confirm)
            {
                lblRegisterStatus.Text = "Passwords do not match.";
                return;
            }

            bool captchaOk = CaptchaControl1.IsValid(); 
            if (!captchaOk)
            {
                lblRegisterStatus.Text = "Captcha incorrect. Please try again.";
                return; 
            }

            try
            {
                string hash = PasswordHasher.ComputeHash(password);

                string xmlPath = Server.MapPath("~/App_Data/Member.xml");
                XDocument doc;

                if (File.Exists(xmlPath))
                    doc = XDocument.Load(xmlPath);
                else
                    doc = new XDocument(new XElement("Members"));

                bool exists = doc.Root
                    .Elements("Member")
                    .Any(m => ((string)m.Element("Username"))
                    .Equals(username, StringComparison.OrdinalIgnoreCase));

                if (exists)
                {
                    lblRegisterStatus.Text = "That username already exists.";
                    return;
                }

                XElement newMember = new XElement("Member",
                    new XElement("Username", username),
                    new XElement("PasswordHash", hash),
                    new XElement("Email", email));

                doc.Root.Add(newMember);
                doc.Save(xmlPath);

                lblRegisterStatus.Text = "Registration successful!";
              

            }

            catch (Exception ex)
            {
                lblRegisterStatus.Text = "Error registering user: " + ex.Message;
            }

        }
    }
}