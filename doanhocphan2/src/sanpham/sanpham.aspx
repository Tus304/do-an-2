<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="sanpham.aspx.cs" Inherits="doanhocphan2.src.danhmucsanpham.danhmucsanpham" %>
<%@ Register Src="~/src/component/header/header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/src/component/footer/footer.ascx" TagPrefix="uc" TagName="Footer" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <link href="../component/header/header.css?v=124" rel="stylesheet" />
 <link href="../component/footer/footer.css?v=124" rel="stylesheet" />
    <link href="sanpham.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <uc:Header runat="server" ID="Header1" />
      
            <div class="product-page">
            <div class="filter-section">
                <h3>Danh mục sản phẩm</h3>
                <asp:DropDownList ID="ddlDanhMuc" runat="server" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged">
                    <asp:ListItem Text="Tất cả" Value=""></asp:ListItem>
                    <asp:ListItem Text="Cà phê" Value="Cà phê"></asp:ListItem>
                    <asp:ListItem Text="Trà" Value="Trà"></asp:ListItem>
                </asp:DropDownList>

                <h3>Thương hiệu</h3>
                <asp:CheckBoxList ID="chkThuongHieu" runat="server" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged">
                    <asp:ListItem Text="Trung Nguyên" Value="Trung Nguyên"></asp:ListItem>
                    <asp:ListItem Text="Nescafe" Value="Nescafe"></asp:ListItem>
                    <asp:ListItem Text="Highlands" Value="Highlands"></asp:ListItem>
                </asp:CheckBoxList>

                <h3>Khối lượng</h3>
                <asp:CheckBoxList ID="chkKhoiLuong" runat="server" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged">
                    <asp:ListItem Text="250g" Value="250g"></asp:ListItem>
                    <asp:ListItem Text="500g" Value="500g"></asp:ListItem>
                    <asp:ListItem Text="1kg" Value="1kg"></asp:ListItem>
                </asp:CheckBoxList>

                <h3>Dung tích</h3>
                <asp:CheckBoxList ID="chkDungTich" runat="server" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged">
                    <asp:ListItem Text="125ml" Value="125ml"></asp:ListItem>
                    <asp:ListItem Text="330ml" Value="330ml"></asp:ListItem>
                </asp:CheckBoxList>

                <h3>Sản phẩm nổi bật</h3>
                <asp:Repeater ID="rptHotProducts" runat="server">
                    <ItemTemplate>
                        <div class="hot-item">
                            <img src='<%# Eval("HinhAnh") %>' width="50" />
                            <p><%# Eval("TenSanPham") %></p>
                            <span class="price"><%# Eval("Gia", "{0:N0} đ") %></span>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <div class="product-list">
                <asp:Repeater ID="rptSanPham" runat="server">
                    <ItemTemplate>
                        <div class="product-card">
                            <img src='<%# Eval("HinhAnh") %>' class="img" />
                            <h4><%# Eval("TenSanPham") %></h4>
                            <p class="price"><%# Eval("Gia", "{0:N0} đ") %></p>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
                <div class="pagination">
    <asp:Repeater ID="rptPages" runat="server" OnItemCommand="rptPages_ItemCommand">
        <ItemTemplate>
            <asp:Button ID="btnPage" runat="server"
                Text='<%# Eval("PageNumber") %>'
                CommandName="ChangePage"
                CommandArgument='<%# Eval("PageNumber") %>'
                CssClass='<%# (bool)Eval("IsCurrent") ? "page-btn active" : "page-btn" %>' />
        </ItemTemplate>
    </asp:Repeater>
</div>


            </div>
        </div>
      
         <uc:Footer runat="server" ID="Footer1" />
    </form>
</body>
</html>

5