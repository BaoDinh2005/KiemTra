using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QLBanSach
{
    public partial class QTSach : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                NapDuLieu();
            }
        }
        private void NapDuLieu()
        {
            // Giả sử bạn có class KetNoi hoặc SqlDataSource
            // string sql = "SELECT * FROM Sach";
            // gvSach.DataSource = ...; // Gán dữ liệu vào
            // gvSach.DataBind();
        }
        protected void gvSach_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvSach.PageIndex = e.NewPageIndex;
            NapDuLieu();
        }

        // Xử lý nút Xóa
        protected void gvSach_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            string maSach = gvSach.DataKeys[e.RowIndex].Value.ToString();
            // Viết code SQL Delete where MaSach = maSach
            // ...
            NapDuLieu(); // Load lại bảng
        }
        protected void btTraCuu_Click(object sender, EventArgs e)
        {
            // Lấy giá trị tên sách người dùng nhập
            string tenSach = txtTen.Text;

            // Viết code gọi dữ liệu từ CSDL theo tên sách
            // Ví dụ: string sql = "SELECT * FROM Sach WHERE TenSach LIKE N'%" + tenSach + "%'";
            // ... Thực hiện truy vấn và gán lại cho GridView

            // Nếu chưa có code xử lý, bạn có thể để trống hoặc gọi lại hàm nạp dữ liệu tạm thời:
            // NapDuLieu(); 
        }

        protected void gvSach_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}