<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="DA_Web_Nang_Cao.src.home.home"%>

<%@ Register Src="../../component/header/headerHome.ascx" TagPrefix="uc" TagName="Header" %>
<%@ Register Src="../../component/footer/footerHome.ascx" TagPrefix="ux" TagName="FooterHome" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="../../component/header/header.css?v=126" />
    <link rel="stylesheet" href="../../component/footer/footer.css?v=126" />
    <link rel="stylesheet" href="home.css?v=124" />
    <script type="text/javascript" src="<%= ResolveUrl("header.js") %>"></script>
</head>
<body>
    <form id="form1" runat="server">
        <uc:Header ID="headerHome" runat="server" />
        <div class="bodyHome">
           <div class="hero-slider-container">
        <div class="hero-slider">
            
            <%-- Slide 1: Máy pha cà phê (Thay thế URL bằng ảnh tối màu của bạn) --%>
            <div class="slide active" style="background-image: url('<%= ResolveUrl("https://demo037099.web30s.vn/datafiles/33596/upload/images/banner/s1.jpg?t=1633939794") %>');">
                <div class="banner-content">
                    <h1 class="banner-title">KHÔNG GIAN CÀ PHÊ NĂNG LƯỢNG</h1>
                    <p class="banner-desc">Cung cấp những ly cà phê tuyệt hảo và đa dạng theo sở thích từng vị khách hàng.</p>
                    <a href="#" class="cta-button">XEM THÊM</a>
                </div>
            </div>

            <%-- Slide 2: Hạt cà phê/Sản phẩm --%>
            <div class="slide" style="background-image: url('<%= ResolveUrl("https://demo037099.web30s.vn/datafiles/33596/upload/images/banner/s2.jpg?t=1752922620") %>');">
                <div class="banner-content">
                    <h1 class="banner-title">TINH HOA HẠT CÀ PHÊ VIỆT</h1>
                    <p class="banner-desc">Chúng tôi tuyển chọn những hạt cà phê Arabica và Robusta tốt nhất từ cao nguyên.</p>
                    <a href="#" class="cta-button">MUA NGAY</a>
                </div>
            </div>

            <%-- Slide 3: Khuyến mãi --%>
            <div class="slide" style="background-image: url('<%= ResolveUrl("https://demo037099.web30s.vn/datafiles/33596/upload/images/banner/s1.jpg?t=1633939794") %>');">
                <div class="banner-content">
                    <h1 class="banner-title">ƯU ĐÃI ĐẶC BIỆT THÁNG NÀY</h1>
                    <p class="banner-desc">Giảm giá 20% cho tất cả các loại máy pha cà phê cao cấp.</p>
                    <a href="#" class="cta-button">ĐẶT HÀNG</a>
                </div>
            </div>
            
        </div>
        
        <!-- Nút chuyển Slide: Gọi hàm JavaScript -->
     
    </div>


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
                <div class="cleanFood">
                    <h3 class="newProduct">Sản Phẩm Mới</h3>
                    <div class="listNewProduct">
                        <asp:Repeater ID="rptProducts" runat="server">
                            <ItemTemplate>
                                <div class="productItem">
                                    <img class="imgItemProduct" src="<%# Eval("img0")%>" />
                                    <div class="inforImgItemProduct">
                                        <h4 class="nameNewProduct"><%# Eval("nameItem") %></h4>
                                        <div class="priceNewProduct">
                                            <span class="priceSell"><%# Eval("promotion").ToString() == "0" ? Eval("price") : Eval("promotion") %>đ</span>
                                            <span class="priceSelled">
                                                <%# Eval("promotion").ToString() == "0" ? "" : "<s>" + Eval("price") + "đ</s>" %>
                                            </span>
                                            <asp:Button runat="server" Text="Mua"
                                                CssClass="addOrder"
                                                CommandName="Add"
                                                CommandArgument='<%# Eval("idItem") %>'
                                                OnCommand="AddOrder_Command" />
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                    </div>
                    <div class="specialProduct">
                        <div class="titleTimeSpecialProduct">
                            <div class="titleSpecialProduct">
                                <h2 class="titleSP">Sản phẩm ưu đãi <u style="color: #96ae00">trong tuần!</u></h2>
                               
                            </div>
                            <div class="timeSpecialProduct">
                                <div class="timeSell">
                                    <p style="font-size: 30px; font-weight: 600">0</p>
                                    <p>Ngày</p>
                                </div>
                                <div class="timeSell">
                                    <p style="font-size: 30px; font-weight: 600">0</p>
                                    <p>Giờ</p>
                                </div>
                                <div class="timeSell">
                                    <p style="font-size: 30px; font-weight: 600">0</p>
                                    <p>Phút</p>
                                </div>
                                <div class="timeSell">
                                    <p style="font-size: 30px; font-weight: 600">0</p>
                                    <p>Giây</p>
                                </div>
                            </div>
                        </div>
                        <div class="itemProduct">

                            <asp:Repeater ID="rptSpecialProduct" runat="server">
                                <ItemTemplate>
                                    <img class="imgItemProduct" src="<%# Eval("img0")%>" />
                                    <div class="inforImgItemProduct">
                                        <h2 class="titleSpecialItems"><%# Eval("nameItem") %></h2>
                                        <div class="priceNewItemsProduct">
                                            <span class="priceSellItemProduct"><%# Eval("promotion").ToString()=="0"?Eval("price"):Eval("promotion")%>đ </span>
                                            <span class="priceSelledItemProduct">
                                                <%# Eval("promotion").ToString() == "0" ? "" : "<s>" + Eval("price") + "đ</s>" %>
                                            </span>
                                        </div>
                                        <p style="margin-top: 15px"><b>Trạng thái:</b><span style="color: #96ae00; font-weight: 600; font-size: 16px"> <%# Eval("satus") %></span></p>
                                        <p><b>Xuất sứ:</b> <%# Eval("origin") %></p>
                                        <p><b>Mã mặt hàng:</b> <%# Eval("idItem") %> </p>
                                        <p><i><%# Eval("descs") %></i></p>
                                        <div class="addItemsProduct">
                                            <div>
                                                <span><b>Số lượng: </b></span>
                                                <asp:DropDownList ID="selectQuantity" runat="server" Style="padding: 5px 10px; border-radius: 5px;">
                                                    <asp:ListItem Text="Số lượng" Value="1" />
                                                    <asp:ListItem Text="1" Value="1" />
                                                    <asp:ListItem Text="2" Value="2" />
                                                    <asp:ListItem Text="3" Value="3" />
                                                    <asp:ListItem Text="4" Value="4" />
                                                    <asp:ListItem Text="5" Value="5" />
                                                    <asp:ListItem Text="6" Value="6" />
                                                    <asp:ListItem Text="7" Value="7" />
                                                    <asp:ListItem Text="8" Value="8" />
                                                </asp:DropDownList>

                                            </div>

                                            <asp:Button runat="server"
                                                CssClass="buttonAddNewOrderHome"
                                                Style="cursor: pointer; border: none; font-size: 14px; font-weight: 500; color: #fff; padding: 10px 20px; background-color: #2d2a6e; transition: 1s; border-radius: 20px;"
                                                Text="THÊM VÀO GIỎ HÀNG"
                                                CommandArgument='<%# Eval("idItem") %>'
                                                OnCommand="AddOrder_Command" />
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                     
                  
                    <div class="cleanFood">
                        <h3 class="newProduct">Sản phẩm bán chạy</h3>
                        <div class="listNewProduct">
                            <asp:Repeater ID="rptSpecialProductPromotion" runat="server">
                                <ItemTemplate>
                                    <div class="productItem">
                                        <img class="imgNewProduct" src="<%# Eval("img0") %>" />
                                        <div style="display: grid; grid-template-columns: 1fr; grid-template-rows: 1fr">
                                            <h4 class="nameNewProduct"><%# Eval("nameItem") %></h4>
                                            <div class="priceNewProduct">
                                                <span class="priceSell"><%# Eval("promotion").ToString()=="0"?Eval("price"):Eval("promotion") %>đ </span>
                                                <span class="priceSelled">
                                                    <%# Eval("promotion").ToString()== "0" ? "" : "<s>" + Eval("price") + "đ</s>" %>
                                                </span>
                                                <asp:Button runat="server" Text="Mua"
                                                    CssClass="addOrder"
                                                    CommandName="Add"
                                                    CommandArgument='<%# Eval("idItem") %>'
                                                    OnCommand="AddOrder_Command" />
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                        <div class="foodGuide">
                           
                            <div class="foodSelectionHuide">

                                <asp:Repeater ID="rptFoodGuide" runat="server">

                                    <ItemTemplate>
                                        <div class="productItem">
                                            <img class="imgNewProduct" src="<%# Eval("img0") %>" />
                                            <div style="padding: 10px; display: grid; grid-template-columns: 1fr; grid-template-rows: 1fr">
                                                <h4 class="nameNewProduct"><%# Eval("nameItem") %></h4>
                                                <p><i style="color: #2d2a6e"><%# Eval("descs")%></i></p>
                                                <p class="learnMore">Tìm hiểu thêm</p>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
      
        <ux:FooterHome ID="footerHome" runat="server" />
    </form>
</body>
</html>
