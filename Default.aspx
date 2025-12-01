<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Assignment5PersonAWeb._Default" %>



<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h1>Assignment 6 – Web Application</h1>
    <p>Created by Lea Flores and Tolani Olatunde</p>


    <p>
        <asp:Label ID="lblWelcome" runat="server" 
                   Font-Bold="true" 
                   ForeColor="DarkBlue" />
    </p>
   

   <h2>Service Directory</h2>

<table class="table table-bordered table-striped">
    <tr>
        <th>Provider</th>
        <th>Component / Service</th>
        <th>Type</th>
        <th>Operation / Method</th>
        <th>Parameters</th>
        <th>Return Type</th>
        <th>Description</th>
        <th>TryIt / GUI</th>
    </tr>

    <!-- Hash DLL -->
    <tr>
        <td>Lea Flores</td>
        <td>HashUtils.dll</td>
        <td>DLL</td>
        <td>PasswordHasher.ComputeHash(string)</td>
        <td>string input</td>
        <td>string (SHA256 hex)</td>
        <td>Used to hash Member/Staff passwords when registering.</td>
        <td><a href="TryIt_Hash.aspx">TryIt – Hash</a></td>
    </tr>

    <!-- Captcha User Control -->
    <tr>
        <td>Lea Flores</td>
        <td>Captcha.ascx</td>
        <td>User Control</td>
        <td>Captcha.IsValid()</td>
        <td>Reads user input</td>
        <td>bool</td>
        <td>Prevents bots from creating accounts.</td>
        <td><a href="TryIt_Captcha.aspx">TryIt – Captcha</a></td>
    </tr>

    <!-- ContentSvc -->
    <tr>
        <td>Lea Flores</td>
        <td>ContentSvc</td>
        <td>Web Service (.asmx)</td>
        <td>GetTopWords(string)</td>
        <td>string paragraph</td>
        <td>string[]</td>
        <td>Returns 10 most frequent words in the text.</td>
        <td><a href="http://webstrar70.fulton.asu.edu/page1/TryIt1.aspx">TryIt – ContentSvc</a></td>
    </tr>

    <!-- PortfolioSvc -->
    <tr>
        <td>Lea Flores</td>
        <td>PortfolioSvc</td>
        <td>Web Service (.asmx)</td>
        <td>AnalyzePortfolio()</td>
        <td>Reads portfolio.json</td>
        <td>string</td>
        <td>Analyzes a JSON stock portfolio and returns summary data.</td>
        <td><a href="http://webstrar70.fulton.asu.edu/page1/TryIt1.aspx">TryIt – PortfolioSvc</a></td>
    </tr>

    <!-- Stock Service -->
    <tr>
        <td>Lea Flores</td>
        <td>Service1 (Stock Price Service)</td>
        <td>Web Service (.asmx)</td>
        <td>GetPrices(string symbolsCsv)</td>
        <td>"AAPL,MSFT,NVDA"</td>
        <td>string</td>
        <td>Returns stock prices from stocks.json (AAPL, MSFT, NVDA, AMZN, TSLA).</td>
        <td><a href="http://webstrar70.fulton.asu.edu/page1/TryIt1.aspx">TryIt – Stock Service</a></td>
    </tr>

    <!-- Tolani's Budget Service -->
    <tr>
        <td>Tolani Olatunde</td>
        <td>Service1 (Budget Calculator)</td>
        <td>Web Service (.asmx)</td>
        <td>CalculateBudget(double,double,double)</td>
        <td>paycheck, bills%, savings%</td>
        <td>string</td>
        <td>Calculates bills, savings, and personal spending breakdown.</td>
        <td><a href="http://webstrar70.fulton.asu.edu/page2/TryIt_budgetForm.aspx">TryIt – Budget</a></td>
    </tr>
</table>


    <h3>Application Description</h3>
    <p>
        This ASP.NET WebForms application supports Member and Staff account creation 
        using XML file storage, SHA256 password hashing, Captcha validation, and 
        authentication with redirecting based on user role.
    </p>

</asp:Content>

