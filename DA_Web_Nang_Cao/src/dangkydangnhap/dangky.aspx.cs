using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace DA_Web_Nang_Cao.src.dangkydangnhap
{
    public partial class dangky : System.Web.UI.Page
    {
        private void GenerateCaptcha()
        {
            string captcha = GenerateRandomCaptchaCode();
            lblCaptcha.Text = captcha;
            Session["Captcha"] = captcha;
        }

        private string GenerateRandomCaptchaCode()
        {
            string chars = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
            Random rand = new Random();
            char[] result = new char[5];
            for (int i = 0; i < result.Length; i++)
            {
                result[i] = chars[rand.Next(chars.Length)];
            }
            return new string(result);
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GenerateCaptcha();
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Kiểm tra mã Captcha
            if (txtCaptcha.Text != Session["Captcha"]?.ToString())
            {
                lblMessage.Text = "❌ Mã bảo mật không đúng!";
                GenerateCaptcha();
                return;
            }

            // Lấy dữ liệu từ form
            string name = txtFullName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string email = txtEmail.Text.Trim();
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();
            string address = txtAddress.Text.Trim();

            // Kiểm tra mật khẩu khớp nhau
            if (password != confirmPassword)
            {
                lblMessage.Text = "❌ Mật khẩu xác nhận không khớp!";
                GenerateCaptcha();
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    // Kiểm tra email trùng
                    string checkEmailSql = "SELECT COUNT(*) FROM USERS WHERE emails = @checkEmail";
                    using (SqlCommand checkCmd = new SqlCommand(checkEmailSql, conn))
                    {
                        checkCmd.Parameters.AddWithValue("@checkEmail", email);
                        int emailCount = (int)checkCmd.ExecuteScalar();

                        if (emailCount > 0)
                        {
                            lblMessage.Text = "⚠️ Email đã tồn tại. Vui lòng sử dụng email khác.";
                            GenerateCaptcha();
                            return;
                        }
                    }

                    // Thêm tài khoản mới
                    string insertSql = @"INSERT INTO USERS 
                        (names, phones, emails, userNames, passwords, roles, addresss, moneys)
                        VALUES (@name, @phone, @email, @username, @password, @role, @address, @money)";

                    using (SqlCommand cmd = new SqlCommand(insertSql, conn))
                    {
                        cmd.Parameters.AddWithValue("@name", name);
                        cmd.Parameters.AddWithValue("@phone", phone);
                        cmd.Parameters.AddWithValue("@email", string.IsNullOrEmpty(email) ? (object)DBNull.Value : email);
                        cmd.Parameters.AddWithValue("@username", username);
                        cmd.Parameters.AddWithValue("@password", password); // Có thể mã hóa SHA256 tại đây nếu cần
                        cmd.Parameters.AddWithValue("@role", "User"); // Mặc định là user
                        cmd.Parameters.AddWithValue("@address", address);
                        cmd.Parameters.AddWithValue("@money", 0);

                        cmd.ExecuteNonQuery();
                    }
                }

                // Đăng ký xong → chuyển đến trang đăng nhập
                Response.Redirect("/src/dangkydangnhap/login");
            }
            catch (Exception ex)
            {
                lblMessage.Text = "❌ Lỗi: " + ex.Message;
            }
        }

        protected void btnRefreshCaptcha_Click(object sender, EventArgs e)
        {
            GenerateCaptcha();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtAddress.Text = "";
            txtConfirmPassword.Text = "";
            txtEmail.Text = "";
            txtFullName.Text = "";
            txtPassword.Text = "";
            txtPhone.Text = "";
            txtUsername.Text = "";
        }
    }
}