using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace doanhocphan2.src.danhmucsanpham
{
    public partial class danhmucsanpham : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CoffeeDB"].ConnectionString;
        static DataTable allProducts;
        static int currentPage = 1;
        int pageSize = 8;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSanPham();
                LoadHotProducts();
            }
        }

        private void LoadSanPham(string where = "")
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT MaSanPham, TenSanPham, Gia, HinhAnh FROM SanPham WHERE 1=1 " + where;
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                allProducts = dt;
                currentPage = 1;
                BindRepeater();
            }
        }

        private void BindRepeater()
        {
            if (allProducts == null || allProducts.Rows.Count == 0)
            {
                rptSanPham.DataSource = null;
                rptSanPham.DataBind();
                rptPages.DataSource = null;
                rptPages.DataBind();
                return;
            }

            int totalItems = allProducts.Rows.Count;
            int totalPages = (int)Math.Ceiling((double)totalItems / pageSize);
            if (currentPage < 1) currentPage = 1;
            if (currentPage > totalPages) currentPage = totalPages;

            int start = (currentPage - 1) * pageSize;
            var pageData = allProducts.AsEnumerable().Skip(start).Take(pageSize);

            rptSanPham.DataSource = pageData.CopyToDataTable();
            rptSanPham.DataBind();

            // tạo danh sách số trang
            var pages = Enumerable.Range(1, totalPages)
                .Select(p => new { PageNumber = p, IsCurrent = (p == currentPage) });
            rptPages.DataSource = pages;
            rptPages.DataBind();
        }

        protected void rptPages_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ChangePage")
            {
                currentPage = Convert.ToInt32(e.CommandArgument);
                BindRepeater();
            }
        }

        private void LoadHotProducts()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT TOP 5 MaSanPham, TenSanPham, Gia, HinhAnh FROM SanPham WHERE Hot = 1";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptHotProducts.DataSource = dt;
                rptHotProducts.DataBind();
            }
        }

        protected void FilterChanged(object sender, EventArgs e)
        {
            string where = "";

            var brands = string.Join(",", chkThuongHieu.Items.Cast<ListItem>().Where(i => i.Selected).Select(i => "'" + i.Value + "'"));
            if (!string.IsNullOrEmpty(brands))
                where += $" AND ThuongHieu IN ({brands})";

            var weights = string.Join(",", chkKhoiLuong.Items.Cast<ListItem>().Where(i => i.Selected).Select(i => "'" + i.Value + "'"));
            if (!string.IsNullOrEmpty(weights))
                where += $" AND KhoiLuong IN ({weights})";

            var volumes = string.Join(",", chkDungTich.Items.Cast<ListItem>().Where(i => i.Selected).Select(i => "'" + i.Value + "'"));
            if (!string.IsNullOrEmpty(volumes))
                where += $" AND DungTich IN ({volumes})";

            LoadSanPham(where);
        }
    }
}