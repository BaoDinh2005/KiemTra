<%@ Page Title="Thêm sách" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ThemSach.aspx.cs" Inherits="QLBanSach.ThemSach" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <div class="card mx-auto" style="max-width: 600px;">
        <div class="card-header bg-success text-white"><h4>THÊM SÁCH MỚI</h4></div>
        <div class="card-body">
            <div class="form-group">
                <label>Tên sách</label>
                <asp:TextBox ID="txtTen" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>Đơn giá</label>
                <asp:TextBox ID="txtDonGia" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>Chủ đề</label>
                <asp:DropDownList ID="ddlChuDe" runat="server" CssClass="form-control" DataSourceID="dsCD" DataTextField="TenCD" DataValueField="MaCD"></asp:DropDownList>
                <asp:SqlDataSource ID="dsCD" runat="server" ConnectionString="<%$ ConnectionStrings:BanSachDBConnectionString %>" SelectCommand="SELECT * FROM [ChuDe]"></asp:SqlDataSource>
            </div>
            <div class="form-group">
                <label>Ảnh bìa</label>
                <asp:FileUpload ID="FHinh" runat="server" CssClass="form-control-file" />
            </div>
            <%--<asp:Button ID="btXuLy" runat="server" Text="Lưu Sách" CssClass="btn btn-success"
                OnClick="btXuLy_Click" />--%>
        </div>
    </div>
</asp:Content>