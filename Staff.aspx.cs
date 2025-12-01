using HashUtils;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using System.IO;

namespace Assignment5PersonAWeb
{
    public partial class Staff : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCreate_Click(object sender, EventArgs e)
        {
            lblStatus.Text = string.Empty;

            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;
            string confirm = txtConfirm.Text;

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblStatus.Text = "Username and password are required.";
                return;
            }

            if (password != confirm)
            {
                lblStatus.Text = "Passwords do not match";
                return;
            }

            try
            {
                string hash = PasswordHasher.ComputeHash(password);

                string xmlPath = Server.MapPath("~/App_Data/Staff.xml");
                XDocument doc;

                if (File.Exists(xmlPath))
                    doc = XDocument.Load(xmlPath);
                else
                    doc = new XDocument(new XElement("Staffs"));

                bool exists = doc.Root
                    .Elements("Staff")
                    .Any(s => ((string)s.Element("Username"))
                        .Equals(username, StringComparison.OrdinalIgnoreCase));

                if (exists)
                {
                    lblStatus.Text = "That stuff username already exists.";
                    return;
                }

                XElement newStaff = new XElement("Staff",
                    new XElement("Username", username),
                    new XElement("PasswordHash", hash)
                );

                doc.Root.Add(newStaff);
                doc.Save(xmlPath);

                lblStatus.Text = "Staff accout created.";


            }

            catch (Exception ex)
            {
                lblStatus.Text = "Error creating staff account: " + ex.Message;
            }
        }
    }
}