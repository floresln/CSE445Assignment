<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Staff.aspx.cs" Inherits="Assignment5PersonAWeb.Staff" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Staff Management</title>
</head>
<body>
   <form id="form1" runat="server">
       <h1>Staff Account Creation</h1>


       <p>
           Username:<br />
           <asp:TextBox ID="txtUsername" runat="server" />
       </p>

       <p>
           Password:<br />
           <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" />
       </p>

       <p>
           Confirm Password:<br />
           <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" /><br />
       </p>
    
       <p>
           <asp:Button ID="btnCreate" runat="server"
               Text="Create Staff Account"
               OnClick="btnCreate_Click" />
       </p>

       <p>
           <asp:Label ID="lblStatus" runat="server" />
       </p>
    </form>
</body>
</html>
