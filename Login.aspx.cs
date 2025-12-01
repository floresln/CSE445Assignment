using HashUtils;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Linq.Expressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using System.IO;

namespace Assignment5PersonAWeb
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            lblStatus.Text = string.Empty;

            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;
            string role = rblRole.SelectedValue; //Member or Staff

            if (string.IsNullOrWhiteSpace(username) || string.IsNullOrWhiteSpace(password))
            {
                lblStatus.Text = "Username and password are required.";
                return;
            }

            try
            {
                bool success = false;
               

                if (role == "Member")
                {
                    string path = Server.MapPath("~/App_Data/Member.xml");
                    if (File.Exists(path))
                    {
                        XDocument doc = XDocument.Load(path);

                        var user = doc.Root
                            .Elements("Member")
                            .FirstOrDefault(m =>
                                string.Equals((string)m.Element("Username"),
                                username,
                                StringComparison.OrdinalIgnoreCase));

                        if (user != null)
                        {
                            string storedHash = (string)user.Element("PasswordHash");
                            success = PasswordHasher.Verify(password, storedHash);
                            
                        }
                    }

                }

                else if (role == "Staff")
                {
                    string path = Server.MapPath("~/App_Data/Staff.xml");
                    if (File.Exists(path))
                    {
                        XDocument doc = XDocument.Load(path);

                        var staff = doc.Root
                            .Elements("Staff")
                            .FirstOrDefault(s =>
                                string.Equals((string)s.Element("Username"),
                                    username,
                                    StringComparison.OrdinalIgnoreCase));

                        if (staff != null)
                        {
                            string storedHash = (string)staff.Element("PasswordHash");
                            success = PasswordHasher.Verify(password, storedHash);
                            
                        }
                    }
                }

                if (success)
                {
                    Session["user"] = username;
                    Session["role"] = role.ToLower(); //member or staff

                    Response.Redirect("Default.aspx");
                }
                else
                {
                    lblStatus.Text = "Invalid username or password.";


                }


            }
            catch (Exception ex)
            {
                lblStatus.Text = "Login error: " + ex.Message;
            }
        }
    }
}