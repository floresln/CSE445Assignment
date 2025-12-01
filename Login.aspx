<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Assignment5PersonAWeb.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Login</h1>

        <p>
            Username:<br />
            <asp:TextBox ID="txtUsername" runat="server" />
        </p>

        <p>
            Password:<br />
            <asp:TextBox ID="txtPassword" runat="server" TextMode ="Password" />
        </p>

        <p>
            <asp:RadioButtonList ID="rblRole" runat="server">
                <asp:ListItem Text="Member" Value="Member" Selected="True" />
                <asp:ListItem Text="Staff" Value="Staff" />
            </asp:RadioButtonList>
        </p>
        
        <p>
            <asp:Button ID="btnLogin" runat="server"
                Text="Login"
                OnClick="btnLogin_Click" />   
        </p>

        <p>
            <asp:Label ID="lblStatus" runat="server" />
        </p>
    </form>
</body>
</html>
