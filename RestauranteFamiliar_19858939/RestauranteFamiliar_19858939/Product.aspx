<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Product.aspx.cs" Inherits="RestauranteFamiliar_19858939.Product" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 189px;
        }
        .auto-style2 {
            width: 36px;
        }
        .auto-style3 {
            width: 189px;
            height: 23px;
        }
        .auto-style4 {
            width: 36px;
            height: 23px;
        }
        .auto-style5 {
            height: 23px;
            width: 285px;
        }
        .auto-style6 {
            width: 285px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; PRODUCT
        <br />
        <table style="width: 61%;">
            <tr>
                <td class="auto-style3">ProductID</td>
                <td class="auto-style4">:</td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtProductP" runat="server" ForeColor="#663300"></asp:TextBox>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Button ID="Button1" runat="server" ForeColor="#996633" Height="22px" Text="Search" Width="80px" OnClick="Button1_Click" />
                </td>
            </tr>
            <tr>
                <td class="auto-style1">CategoryID</td>
                <td class="auto-style2">:</td>
                <td class="auto-style6">
                    <asp:TextBox ID="txtCategoryP" runat="server" ForeColor="#663300" Width="188px" placeholder="10"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">SupplierID</td>
                <td class="auto-style2">:</td>
                <td class="auto-style6">
                    <asp:TextBox ID="txtSupP" runat="server" ForeColor="#663300" Width="187px"></asp:TextBox>
                </td>
            </tr>
        </table>
        <table style="width: 61%;">
            <tr>
                <td class="auto-style3">Product</td>
                <td class="auto-style4">:</td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtproduct" runat="server" ForeColor="#663300" Width="182px" placeholder="Hamburguesa Especial"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">Description</td>
                <td class="auto-style2">:</td>
                <td class="auto-style6">
                    <asp:TextBox ID="txtDescriP" runat="server" ForeColor="#663300" Width="177px" placeholder="Carne de res, queso, lechuga..."></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">Image</td>
                <td class="auto-style2">:</td>
                <td class="auto-style6">
                    <asp:TextBox ID="txtImageP" runat="server" ForeColor="#663300" Width="181px"></asp:TextBox>
                </td>
            </tr>
        </table>
        <table style="width: 61%;">
            <tr>
                <td class="auto-style3">Price</td>
                <td class="auto-style4">:</td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtPriceP" runat="server" ForeColor="#663300" Width="179px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">NumberInStock</td>
                <td class="auto-style2">:</td>
                <td class="auto-style6">
                    <asp:TextBox ID="txtnumberStock" runat="server" ForeColor="#663300" Width="178px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">NumberOnOrder</td>
                <td class="auto-style2">:</td>
                <td class="auto-style6">
                    <asp:TextBox ID="txtnumberOrder" runat="server" ForeColor="#663300" Width="183px"></asp:TextBox>
                </td>
            </tr>
        </table>
        <table style="width: 61%;">
            <tr>
                <td class="auto-style3">ReorderLevel</td>
                <td class="auto-style4">:</td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtLevel" runat="server" ForeColor="#663300" Width="184px"></asp:TextBox>
                </td>
            </tr>
        </table>
        <br />
        &nbsp;&nbsp;&nbsp;
        <asp:Button ID="Button2" runat="server" ForeColor="#996633" Height="38px" Text="New" Width="90px" OnClick="Button2_Click" />
&nbsp;
        <asp:Button ID="Button3" runat="server" ForeColor="#996633" Height="38px" Text="Save" Width="90px" OnClick="Button3_Click" />
&nbsp;
        <asp:Button ID="Button4" runat="server" ForeColor="#996633" Height="38px" Text="Update" Width="90px" OnClick="Button4_Click" />
&nbsp;
        <asp:Button ID="Button5" runat="server" ForeColor="#996633" Height="38px" Text="Delete" Width="90px" OnClick="Button5_Click" />
&nbsp;
        <asp:Button ID="Button6" runat="server" ForeColor="#996633" Height="38px" Text="Show" Width="90px" OnClick="Button6_Click" />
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
        <asp:Button ID="Button8" runat="server" ForeColor="#996633" Height="38px" Text="Employee" Width="90px" />
    </form>
</body>
</html>
