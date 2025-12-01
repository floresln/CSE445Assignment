<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default_A.aspx.cs" Inherits="Assignment5PersonAWeb.Default_A" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Assignment 5 - Person A</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <h1>Default Page</h1>
            <h3>Lea Flores</h3>

            <h2>Directory</h2>
                <ul>
                    <li><asp:HyperLink runat="server" NavigateUrl="~/TryIt_Hash.aspx" Text="TryIt: Hash DLL" /></li>
                    <li><asp:HyperLink runat="server" NavigateUrl="~/TryIt_Captcha.aspx" Text="TryIt: Captcha Control" /></li>
                </ul>
        </div>
    </form>
</body>
</html>
