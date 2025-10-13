<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="doanhocphan2.src.home.home" %>
<%@ Register Src="~/src/component/header/header.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="~/src/component/footer/footer.ascx" TagPrefix="uc" TagName="Footer" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../component/header/header.css?v=124" rel="stylesheet" />
    <link href="../component/footer/footer.css?v=124" rel="stylesheet" />
    <link href="home.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
         <uc:Header runat="server" ID="Header1" />

        <div class="intro-bar">
    <div class="container-intro">
        <div class="intro-item">
            <img src="https://demo037099.web30s.vn/datafiles/33596/upload/images/icon-1.png?t=1752922604);" alt="Đa dạng cà phê" />
            <h3>ĐA DẠNG CÀ PHÊ</h3>
            <p>Các loại cà phê rang xay nguyên hạt, pha phin, pha máy, Espresso...</p>
        </div>
        <div class="intro-item">
            <img src="https://demo037099.web30s.vn/datafiles/33596/upload/images/icon-2.png?t=1752922604" alt="Hương thơm tuyệt vời" />
            <h3>HƯƠNG THƠM TUYỆT VỜI</h3>
            <p>Thưởng thức hương vị tinh túy của đất trời với niềm đam mê cà phê.</p>
        </div>
        <div class="intro-item">
            <img src="https://demo037099.web30s.vn/datafiles/33596/upload/images/icon-3.png?t=1752922604" alt="Chất lượng cao" />
            <h3>CHẤT LƯỢNG CAO</h3>
            <p>Niềm tự hào là sản phẩm cà phê rang xay nguyên chất.</p>
        </div>
    </div>
</div>


    <div class="menu-container">
    <h2 class="menu-title">Menu Mocca</h2>
    <h3 class="menu-subtitle">Thực đơn</h3>

    <!-- Grid chia 2 cột -->
    <div class="menu-grid">
        <asp:Repeater ID="rptSanPham" runat="server">
            <ItemTemplate>
                <div class="menu-item">
                    <img src='<%# Eval("HinhAnh") %>' alt="Sản phẩm" />
                    <div>
                        <h4><%# Eval("TenSanPham") %></h4>
                        <p><%# Eval("MoTa") %></p>
                    </div>
                    <span class="price"><%# String.Format("{0:N0} đ", Eval("Gia")) %></span>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <!-- Phân trang -->
    <div class="pagination">
        <asp:Repeater ID="rptPages" runat="server" OnItemCommand="rptPages_ItemCommand">
            <ItemTemplate>
                <asp:LinkButton ID="lnkPage" runat="server"
                    CommandName="Page"
                    CommandArgument='<%# Eval("PageNumber") %>'
                    CssClass='<%# (bool)Eval("IsCurrent") ? "active-page" : "page-link" %>'>
                    <%# Eval("PageNumber") %>
                </asp:LinkButton>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</div>

        <hr class="section-divider" />

<div class="hot-product-section">
    <h3 class="section-subtitle">Menu Mocca</h3>
    <h2 class="section-title">Sản Phẩm Bán Chạy</h2>

    <div class="hot-product-grid">
        <asp:Repeater ID="rptHotProduct" runat="server">
            <ItemTemplate>
                <div class="hot-product-card">
                    <div class="hot-img-box">
                        <img src='<%# Eval("HinhAnh") %>' alt='<%# Eval("TenSanPham") %>' />
                    </div>
                    <div class="hot-info">
                        <span class="hot-price"><%# String.Format("{0:N0} đ", Eval("Gia")) %></span>
                        <h4><%# Eval("TenSanPham") %></h4>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</div>

        <uc:Footer runat="server" ID="Footer1" />
    
    </form>
</body>
</html>
