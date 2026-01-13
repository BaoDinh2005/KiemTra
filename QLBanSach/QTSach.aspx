<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="QTSach.aspx.cs" Inherits="QLBanSach.QTSach" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    
    <h2>TRANG QUẢN TRỊ SÁCH</h2>
    <hr />
    
    <div class="row mb-2">
        <div class="col-md-6">
            <div class="form-inline">
                Tựa sách 
                <asp:TextBox ID="txtTen" runat="server" placeholder="Nhập tựa sách cần tìm" CssClass="form-control ml-2" Width="300"></asp:TextBox>
                <asp:SqlDataSource ID="dsSach" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:BanSachDBConnectionString %>" 
                    SelectCommand="SELECT * FROM [Sach] WHERE ([TenSach] LIKE N'%' + @TenSach + '%')"
    
                    UpdateCommand="UPDATE [Sach] SET [TenSach] = @TenSach, [DonGia] = @DonGia, [KhuyenMai] = @KhuyenMai WHERE [MaSach] = @MaSach"
    
                    DeleteCommand="DELETE FROM [Sach] WHERE [MaSach] = @MaSach">
    
                    <SelectParameters>
                        <asp:ControlParameter ControlID="txtTen" Name="TenSach" PropertyName="Text" Type="String" DefaultValue="" ConvertEmptyStringToNull="false" />
                    </SelectParameters>
                </asp:SqlDataSource>
                <asp:Button ID="btTraCuu" runat="server" Text="Tra cứu" CssClass="btn btn-info ml-2" OnClick="btTraCuu_Click" />                  
            </div>
        </div>
        <div class="col-md-6 text-right">
            <a href="ThemSach.aspx" class="btn btn-success">Thêm sách mới</a>
        </div>
    </div>

    <div class="row">
        <div class="col-md-12">
            <asp:GridView ID="gvSach" runat="server" AutoGenerateColumns="False" 
    CssClass="table table-bordered table-hover"
    AllowPaging="True" PageSize="4" 
    DataKeyNames="MaSach" DataSourceID="dsSach">
    
    <HeaderStyle BackColor="#990000" ForeColor="White" HorizontalAlign="Center" />
    <PagerStyle BackColor="#FFFFCC" HorizontalAlign="Center" CssClass="p-2" />

    <Columns>
        <%-- Cột 1: Tựa sách (Cho phép sửa) --%>
        <asp:TemplateField HeaderText="Tựa sách">
            <ItemTemplate>
                <asp:Label ID="lblTen" runat="server" Text='<%# Eval("TenSach") %>'></asp:Label>
            </ItemTemplate>
            <EditItemTemplate>
                <%-- Dùng Bind để cập nhật lại tên sách --%>
                <asp:TextBox ID="txtEditTen" runat="server" Text='<%# Bind("TenSach") %>' CssClass="form-control"></asp:TextBox>
            </EditItemTemplate>
            <ItemStyle Width="25%" ForeColor="#660066" />
        </asp:TemplateField>

        <%-- Cột 2: Ảnh bìa (KHÔNG sửa, chỉ hiện ảnh) --%>
        <asp:TemplateField HeaderText="Ảnh bìa">
            <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
            <ItemTemplate>
                <asp:Image ID="imgBia" runat="server" 
                    ImageUrl='<%# "~/Bia_sach/" + Eval("Hinh") %>' Width="80px" />
            </ItemTemplate>
            <%-- Khi chuyển sang chế độ Sửa, vẫn hiển thị ảnh như cũ (không cho sửa ảnh) --%>
            <EditItemTemplate>
                <asp:Image ID="imgBiaEdit" runat="server" 
                    ImageUrl='<%# "~/Bia_sach/" + Eval("Hinh") %>' Width="80px" />
            </EditItemTemplate>
        </asp:TemplateField>

        <%-- Cột 3: Đơn giá (Cho phép sửa) --%>
        <asp:TemplateField HeaderText="Đơn giá">
            <ItemTemplate>
                <asp:Label ID="lblGia" runat="server" Text='<%# Eval("DonGia", "{0:#,##0} đồng") %>'></asp:Label>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtEditGia" runat="server" Text='<%# Bind("DonGia") %>' CssClass="form-control"></asp:TextBox>
            </EditItemTemplate>
            <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="15%" />
        </asp:TemplateField>

        <%-- Cột 4: Khuyến mãi (Cho phép sửa bằng CheckBox) --%>
        <asp:TemplateField HeaderText="Khuyến mãi">
            <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="10%" />
            <ItemTemplate>
                <%-- Hiện chữ x nếu là true --%>
                <asp:Label ID="lblKM" runat="server" Text='<%# (bool)Eval("KhuyenMai") == true ? "x" : "" %>'></asp:Label>
            </ItemTemplate>
            <EditItemTemplate>
                <%-- Hiện Checkbox để tick chọn --%>
                <asp:CheckBox ID="chkKhuyenMai" runat="server" Checked='<%# Bind("KhuyenMai") %>' />
            </EditItemTemplate>
        </asp:TemplateField>

        <%-- Cột 5: Thao tác (Đổi nút Sửa/Xóa thành Ghi/Không) --%>
        <asp:TemplateField HeaderText="Chọn thao tác">
            <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Width="20%" />
            
            <%-- Trạng thái bình thường: Nút Sửa (Xanh dương) - Xóa (Đỏ) --%>
            <ItemTemplate>
                <asp:Button ID="btnSua" runat="server" Text="Sửa" CommandName="Edit" 
                    CssClass="btn btn-info text-white" />
                
                <asp:Button ID="btnXoa" runat="server" Text="Xoá" CommandName="Delete" 
                    OnClientClick="return confirm('Bạn có chắc chắn muốn xóa sách này không?');" 
                    CssClass="btn btn-danger" />
            </ItemTemplate>
            
            <%-- Trạng thái Sửa: Nút Ghi (Xanh lá) - Không (Vàng) --%>
            <EditItemTemplate>
                <asp:Button ID="btnGhi" runat="server" Text="Ghi" CommandName="Update" 
                    CssClass="btn btn-success" />
                    
                <asp:Button ID="btnKhong" runat="server" Text="Không" CommandName="Cancel" 
                    CssClass="btn btn-warning" />
            </EditItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>
        </div>
    </div>

</asp:Content>