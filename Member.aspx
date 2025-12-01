<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Member.aspx.cs" Inherits="Assignment5PersonAWeb.Member" %>
<%@ Register Src="~/Captcha.ascx" TagPrefix="uc" TagName="Captcha" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Member Area</title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Member Registration</h1>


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
            Email:<br />
            <asp:TextBox ID="txtEmail" runat="server" /><br /><br />
        </p>

         <p>
            <uc:Captcha ID="CaptchaControl1" runat="server" />
        </p>
        
        <p>
            <asp:Button ID="btnRegister" runat="server"
                Text="Register"
                OnClick="btnRegister_Click" />
        </p>

        <p>
            <asp:Label ID="lblRegisterStatus" runat="server" />
        </p>
    </form>
</body>
</html>
