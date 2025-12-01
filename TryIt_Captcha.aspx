<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TryIt_Captcha.aspx.cs" Inherits="Assignment5PersonAWeb.TryIt_Captcha" %>
<%@ Register Src="~/Captcha.ascx" TagPrefix="uc" TagName="Captcha" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>TryIt - Captcha</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>TryIt: Captcha User Control</h1>

            <uc:Captcha ID="Captcha1" runat="server" />
            <br /><br />

            <asp:Button ID ="btnCheck" runat="server" Text="Submit" OnClick="btnCheck_Click" />
            <br /><br />

            <asp:Label ID ="lblResult" runat="server" Font-Bold="true"></asp:Label>
        </div>
    </form>
</body>
</html>
