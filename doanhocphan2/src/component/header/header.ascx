<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="header.ascx.cs" Inherits="doanhocphan2.src.component.header.WebUserControl1" %>


<div class="header">
    <div class="header-top">
        <!-- Ô tìm kiếm -->
      <div class="search-box">
    <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Nhập từ khóa..." />
    <asp:Button ID="btnSearch" runat="server" Text="Tìm kiếm" CssClass="search-btn" OnClick="btnSearch_Click" />
   </div>

        <!-- Logo -->
        <div>
            <span class="logo-text">Mocca</span>
        </div>

        <!-- Icon tài khoản + giỏ hàng -->
        <div class="user-menu">
            <a href="#"><i class="fa fa-user"></i> Tài khoản</a>
            <a href="#"><i class="fa fa-shopping-cart"></i> Giỏ hàng (0)</a>
        </div>
    </div>

    <!-- Menu chính -->
   <nav class="main-nav">
    <ul>
        <li><a href='<%= ResolveUrl("~/src/home/home.aspx") %>'>Trang chủ</a></li>
        <li><a href='<%= ResolveUrl("~/src/sanpham/sanpham.aspx") %>'>Sản phẩm</a></li>
        <li><a href='<%= ResolveUrl("~/src/dichvu/dichvu.aspx") %>'>Dịch vụ</a></li>
        <li><a href='<%= ResolveUrl("~/src/tintuc/tintuc.aspx") %>'>Tin tức</a></li>
        <li><a href='<%= ResolveUrl("~/src/lienhe/lienhe.aspx") %>'>Liên hệ</a></li>
    </ul>
</nav>

</div>
