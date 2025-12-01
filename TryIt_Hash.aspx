<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TryIt_Hash.aspx.cs" Inherits="Assignment5PersonAWeb.TryIt_Hash" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>TryIt - Hash DLL</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>TryIt: Hash DLL</h1>

            <p>Enter text to hash using SHA256:</p>

            <asp:TextBox ID="txtInput" runat="server" Width="300"></asp:TextBox>
            <br /><br />

            <asp:Button ID="btnHash" runat="server" Text="Compute Hash" OnClick="btnHash_Click" />
            <br /><br />

            <asp:Label ID="lblResult" runat="server" Font-Bold="true"></asp:Label>
        </div>
    </form>
</body>
</html>
