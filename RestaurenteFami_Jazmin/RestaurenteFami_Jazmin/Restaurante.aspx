<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Restaurante.aspx.cs" Inherits="RestaurenteFami_Jazmin.Restaurante" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">

        .auto-style1 {
            width: 227px;
        }
        .auto-style2 {
            width: 15px;
        }
        .auto-style5 {
            width: 354px;
        }
        .auto-style4 {
            width: 18px;
        }
        .auto-style6 {
            width: 227px;
            height: 24px;
        }
        .auto-style7 {
            width: 15px;
            height: 24px;
        }
        .auto-style8 {
            width: 354px;
            height: 24px;
        }
        #Select1 {
            width: 125px;
        }
        .auto-style9 {
            width: 225px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
            <asp:ScriptManager ID="ScriptManager1" runat="server" />

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
        
            </ContentTemplate>
    </asp:UpdatePanel>

        <div>
            <div style="width: 609px">
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Label ID="Label1" runat="server" ForeColor="#663300" Text="RESTAURANTE FAMILIAR JAZMÍN"></asp:Label>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            </div>
            <table style="width: 71%; height: 85px;">
                <tr>
                    <td class="auto-style1">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; IdOrden</td>
                    <td class="auto-style2">:</td>
                    <td class="auto-style5">
                        <asp:TextBox ID="txtOrden" runat="server" ForeColor="#663300" Width="87px"></asp:TextBox>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Button ID="Button1" runat="server" ForeColor="#996633" Height="22px" Text="Search" Width="80px" OnClick="Button1_Click" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style6">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Tiempo de comida</td>
                    <td class="auto-style7">:</td>
                    <td class="auto-style8">
                        <asp:DropDownList ID="ddlTiempoComida" runat="server" AutoPostBack="True" Height="17px" Width="128px" OnSelectedIndexChanged="ddlTiempoComida_SelectedIndexChanged">
                            <asp:ListItem Text="-- Seleccione --" Value="0"></asp:ListItem>
                            <asp:ListItem Text="Desayuno" Value="Desayuno"></asp:ListItem>
                            <asp:ListItem Text="Almuerzo" Value="Almuerzo"></asp:ListItem>
                            <asp:ListItem Text="Cena" Value="Cena"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Comida</td>
                    <td class="auto-style2">:</td>
                    <td class="auto-style5">
                        <asp:DropDownList ID="ddlComida" runat="server" Height="17px" Width="129px">
                            <asp:ListItem Text="-- Seleccione primero el tiempo --" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
            </table>
            <table style="width: 71%;">
                <tr>
                    <td class="auto-style9">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Bebida</td>
                    <td class="auto-style4">:</td>
                    <td>
                        <asp:DropDownList ID="ddlBebida" runat="server" Height="17px" Width="129px">
                            <asp:ListItem Text="-- Seleccione una bebida--" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style9">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Cantidad</td>
                    <td class="auto-style4">:</td>
                    <td>
                        <asp:TextBox ID="txtCantidad" runat="server" ForeColor="#663300"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style9">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Total$</td>
                    <td class="auto-style4">:</td>
                    <td>
                        <asp:TextBox ID="txtTotal" runat="server" ForeColor="#663300" placeholder="11"></asp:TextBox>
                    </td>
                </tr>
            </table>
            <div style="width: 516px; margin-left: 120px;">
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:GridView ID="GridView1" runat="server" BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px" CellPadding="2" ForeColor="Black" GridLines="None" style="margin-left: 0px" Width="430px">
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
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            </div>
            <br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="Button2" runat="server" ForeColor="#996633" Height="38px" OnClick="Button2_Click" Text="New" Width="90px" />
            &nbsp;
            <asp:Button ID="Button3" runat="server" ForeColor="#996633" Height="38px" OnClick="Button3_Click" Text="Save" Width="90px" />
            &nbsp;
            <asp:Button ID="Button4" runat="server" ForeColor="#996633" Height="38px" Text="Update" Width="90px" OnClick="Button4_Click" />
            &nbsp;
            <asp:Button ID="Button5" runat="server" ForeColor="#996633" Height="38px" Text="Delete" Width="90px" OnClick="Button5_Click" />
            &nbsp;
            <asp:Button ID="Button6" runat="server" ForeColor="#996633" Height="38px" Text="Show" Width="90px" OnClick="Button6_Click" />
            <br />
        </div>
    </form>
</body>
</html>
