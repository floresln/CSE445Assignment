<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Captcha.ascx.cs" Inherits="Assignment5PersonAWeb.Captcha" %>

<div>
    <asp:Label ID="lblPrompt" runat="server" Text="Ender the code: "></asp:Label>
    <asp:Label ID="lblCode" runat="server" Font-Bold="true" />
    <br /><br />

    <asp:Textbox ID="txtUserInput" runat="server" Width="120"></asp:Textbox>
    <br /><br />

    <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
    <br /><br />

    <asp:Button ID="btnRefresh" runat="server" Text="New Code" OnClick="btnRefresh_Click" />
    <br /><br />

</div>