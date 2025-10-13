using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace doanhocphan2.src.home
{
    public partial class home : System.Web.UI.Page
    {
        private int pageSize = 10;
        private int currentPage
        {
            get { return ViewState["CurrentPage"] != null ? (int)ViewState["CurrentPage"] : 1; }
            set { ViewState["CurrentPage"] = value; }
        }

        private int totalPages;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSanPham();
                LoadSanPhamHot();
            }
        }

        private void LoadSanPham()
        {
            string connStr = ConfigurationManager.ConnectionStrings["CoffeeDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT MaSanPham, TenSanPham, MoTa, Gia, HinhAnh FROM SanPham WHERE Hot = 0 ORDER BY MaSanPham";

                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                int totalItems = dt.Rows.Count;
                totalPages = (int)Math.Ceiling((double)totalItems / pageSize);

                if (currentPage > totalPages) currentPage = totalPages;
                if (currentPage < 1) currentPage = 1;

                int start = (currentPage - 1) * pageSize;
                var pagedRows = dt.AsEnumerable().Skip(start).Take(pageSize);

                if (pagedRows.Any())
                    rptSanPham.DataSource = pagedRows.CopyToDataTable();
                else
                    rptSanPham.DataSource = null;

                rptSanPham.DataBind();

                // tạo số trang
                DataTable dtPages = new DataTable();
                dtPages.Columns.Add("PageNumber", typeof(int));
                dtPages.Columns.Add("IsCurrent", typeof(bool));

                for (int i = 1; i <= totalPages; i++)
                {
                    DataRow dr = dtPages.NewRow();
                    dr["PageNumber"] = i;
                    dr["IsCurrent"] = (i == currentPage);
                    dtPages.Rows.Add(dr);
                }

                rptPages.DataSource = dtPages;
                rptPages.DataBind();
            }
        }

        protected void rptPages_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Page")
            {
                currentPage = Convert.ToInt32(e.CommandArgument);
                LoadSanPham();
            }
        }
        private void LoadSanPhamHot()
        {
            string connStr = ConfigurationManager.ConnectionStrings["CoffeeDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT TOP 10 MaSanPham, TenSanPham, Gia, HinhAnh FROM SanPham WHERE Hot = 1 ORDER BY NgayTao DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptHotProduct.DataSource = dt;
                rptHotProduct.DataBind();
            }
        }
    } 
}