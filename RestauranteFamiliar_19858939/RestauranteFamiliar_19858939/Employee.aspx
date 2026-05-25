<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Employee.aspx.cs" Inherits="RestauranteFamiliar_19858939.Employee" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 201px;
        }
        .auto-style2 {
            width: 24px;
        }
        .auto-style3 {
            width: 201px;
            height: 26px;
        }
        .auto-style4 {
            width: 24px;
            height: 26px;
        }
        .auto-style5 {
            height: 26px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <p style="margin-left: 160px">
&nbsp;&nbsp;&nbsp; EMPLOYEE</p>
        </div>
        <table style="width: 63%;">
            <tr>
                <td class="auto-style3">EmployeeID</td>
                <td class="auto-style4">:</td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtEmploE" runat="server" ForeColor="#663300" Width="122px"></asp:TextBox>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Button ID="Button1" runat="server" ForeColor="#996633" Height="22px" Text="Search" Width="80px" />
                </td>
            </tr>
            <tr>
                <td class="auto-style1">LastName</td>
                <td class="auto-style2">:</td>
                <td>
                    <asp:TextBox ID="txtLastE" runat="server" ForeColor="#663300" Width="230px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">FirstName</td>
                <td class="auto-style2">:</td>
                <td>
                    <asp:TextBox ID="txtFirstE" runat="server" ForeColor="#663300" Width="230px"></asp:TextBox>
                </td>
            </tr>
        </table>
        <table style="width: 63%;">
            <tr>
                <td class="auto-style1">MiddleInitial</td>
                <td class="auto-style2">:</td>
                <td>
                    <asp:TextBox ID="txtMiddE" runat="server" ForeColor="#663300" Width="230px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">Address</td>
                <td class="auto-style2">:</td>
                <td>
                    <asp:TextBox ID="txtAddE" runat="server" ForeColor="#663300" Width="230px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">City</td>
                <td class="auto-style2">:</td>
                <td>
                    <asp:TextBox ID="txtCityE" runat="server" ForeColor="#663300" Width="230px"></asp:TextBox>
                </td>
            </tr>
        </table>
        <table style="width: 63%;">
            <tr>
                <td class="auto-style1">State</td>
                <td class="auto-style2">:</td>
                <td>
                    <asp:TextBox ID="txtStateE" runat="server" ForeColor="#663300" Width="230px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">ZipCode</td>
                <td class="auto-style2">:</td>
                <td>
                    <asp:TextBox ID="txtZipE" runat="server" ForeColor="#663300" Width="230px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">Phone</td>
                <td class="auto-style2">:</td>
                <td>
                    <asp:TextBox ID="txtPhoneE" runat="server" ForeColor="#663300" Width="230px"></asp:TextBox>
                </td>
            </tr>
        </table>
        <table style="width: 63%;">
            <tr>
                <td class="auto-style1">EmailAddress</td>
                <td class="auto-style2">:</td>
                <td>
                    <asp:TextBox ID="txtEmailE" runat="server" ForeColor="#663300" Width="230px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">Password</td>
                <td class="auto-style2">:</td>
                <td>
                    <asp:TextBox ID="txtPassE" runat="server" ForeColor="#663300" Width="230px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">Status</td>
                <td class="auto-style2">:</td>
                <td>
                    <asp:TextBox ID="txtStatusE" runat="server" ForeColor="#663300" Width="230px"></asp:TextBox>
                </td>
            </tr>
        </table>
        &nbsp;
        <asp:Button ID="Button2" runat="server" ForeColor="#996633" Height="38px" Text="New" Width="90px" />
&nbsp;
        <asp:Button ID="Button3" runat="server" ForeColor="#996633" Height="38px" Text="Save" Width="90px" />
&nbsp;
        <asp:Button ID="Button4" runat="server" ForeColor="#996633" Height="38px" Text="Update" Width="90px" />
&nbsp;
        <asp:Button ID="Button5" runat="server" ForeColor="#996633" Height="38px" Text="Delete" Width="90px" />
&nbsp;
        <asp:Button ID="Button6" runat="server" ForeColor="#996633" Height="38px" Text="Show" Width="90px" />
        <br />
        <div style="margin-left: 160px">
            <asp:GridView ID="GridView1" runat="server" BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px" CellPadding="2" ForeColor="Black" GridLines="None" style="margin-left: 0px" Width="198px">
                <AlternatingRowStyle BackColor="PaleGoldenrod" />
                <FooterStyle BackColor="Tan" />
                <HeaderStyle BackColor="Tan" Font-Bold="True" />
                <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
                <SortedAscendingCellStyle BackColor="#FAFAE7" />
                <SortedAscendingHeaderStyle BackColor="#DAC09E" />
                <SortedDescendingCellStyle BackColor="#E1DB9C" />
                <SortedDescendingHeaderStyle BackColor="#C2A47B" />
            </asp:GridView>
        </div>
        <br />
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="Button7" runat="server" ForeColor="#996633" Height="38px" Text="Order" Width="90px" />
&nbsp;
        <asp:Button ID="Button8" runat="server" ForeColor="#996633" Height="38px" Text="Product" Width="90px" />
    </form>
</body>
</html>
