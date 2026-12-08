/* =====================================================================
   HỆ THỐNG ĐẶT LỊCH BẢO DƯỠNG & SỬA CHỮA XE MÁY - NHÓM 22
   Script 1/2: Tạo cơ sở dữ liệu và các bảng
   Chạy trên SQL Server 2014 trở lên (SSMS: mở file -> Execute / F5)
   Các bảng được chuyển từ biểu đồ lớp (Hình 2.67 - 2.69)
   ===================================================================== */
USE master;
GO
IF DB_ID(N'QLDatLichXeMay') IS NOT NULL
BEGIN
    ALTER DATABASE QLDatLichXeMay SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE QLDatLichXeMay;
END
GO
CREATE DATABASE QLDatLichXeMay;
GO
USE QLDatLichXeMay;
GO

/* ---------- NguoiDung (gộp NhanVien + KhachHang, phân biệt bằng VaiTro) ---------- */
CREATE TABLE NguoiDung (
    MaND          INT IDENTITY(1,1) PRIMARY KEY,
    HoTen         NVARCHAR(100) NOT NULL,
    SoDienThoai   VARCHAR(15)   NOT NULL UNIQUE,
    Email         VARCHAR(100)  NULL,
    MatKhauHash   CHAR(64)      NOT NULL,            -- SHA-256 dạng HEX
    VaiTro        NVARCHAR(20)  NOT NULL,
    TrangThai     NVARCHAR(20)  NOT NULL DEFAULT N'Hoạt động',
    SoLanSai      INT           NOT NULL DEFAULT 0,  -- QĐ10
    KhoaDen       DATETIME      NULL,                -- QĐ10: tạm khóa đến thời điểm này
    DiaChi        NVARCHAR(200) NULL,                -- thuộc tính của KhachHang
    NgayTao       DATETIME      NOT NULL DEFAULT GETDATE(),
    CONSTRAINT CK_NguoiDung_VaiTro    CHECK (VaiTro IN (N'Khách hàng', N'Tiếp nhận', N'Kỹ thuật viên', N'Quản lý')),
    CONSTRAINT CK_NguoiDung_TrangThai CHECK (TrangThai IN (N'Hoạt động', N'Tạm khóa', N'Bị khóa')),
    CONSTRAINT CK_NguoiDung_SoLanSai  CHECK (SoLanSai >= 0)
);
-- Email không bắt buộc nhưng nếu có thì không được trùng
CREATE UNIQUE INDEX UX_NguoiDung_Email ON NguoiDung(Email) WHERE Email IS NOT NULL;
GO

/* ---------- XeMay ---------- */
CREATE TABLE XeMay (
    MaXe        INT IDENTITY(1,1) PRIMARY KEY,
    BienSo      VARCHAR(20)  NOT NULL UNIQUE,         -- QĐ09
    HangXe      NVARCHAR(50) NOT NULL,
    DongXe      NVARCHAR(50) NOT NULL,
    NamSanXuat  INT          NULL,
    SoKm        INT          NOT NULL DEFAULT 0,
    MaKH        INT          NOT NULL REFERENCES NguoiDung(MaND),
    CONSTRAINT CK_XeMay_SoKm CHECK (SoKm >= 0)
);
GO

/* ---------- DichVu, PhuTung ---------- */
CREATE TABLE DichVu (
    MaDV            INT IDENTITY(1,1) PRIMARY KEY,
    TenDV           NVARCHAR(100) NOT NULL UNIQUE,
    NhomDV          NVARCHAR(50)  NOT NULL,
    MoTa            NVARCHAR(300) NULL,
    ThoiGianDuKien  INT           NOT NULL,           -- phút
    DonGia          DECIMAL(18,0) NOT NULL,
    TrangThai       NVARCHAR(20)  NOT NULL DEFAULT N'Đang áp dụng',
    CONSTRAINT CK_DichVu_Gia       CHECK (DonGia >= 0),
    CONSTRAINT CK_DichVu_TrangThai CHECK (TrangThai IN (N'Đang áp dụng', N'Ngừng áp dụng'))   -- QĐ08
);
CREATE TABLE PhuTung (
    MaPT        INT IDENTITY(1,1) PRIMARY KEY,
    TenPT       NVARCHAR(100) NOT NULL UNIQUE,
    DonViTinh   NVARCHAR(20)  NOT NULL,
    DonGia      DECIMAL(18,0) NOT NULL,
    TrangThai   NVARCHAR(20)  NOT NULL DEFAULT N'Đang áp dụng',
    CONSTRAINT CK_PhuTung_Gia       CHECK (DonGia >= 0),
    CONSTRAINT CK_PhuTung_TrangThai CHECK (TrangThai IN (N'Đang áp dụng', N'Ngừng áp dụng'))
);
GO

/* ---------- KhungGio (QĐ01) ---------- */
CREATE TABLE KhungGio (
    MaKG        INT IDENTITY(1,1) PRIMARY KEY,
    Ngay        DATE NOT NULL,
    GioBatDau   TIME NOT NULL,
    GioKetThuc  TIME NOT NULL,
    SucChua     INT  NOT NULL,
    SoDaDat     INT  NOT NULL DEFAULT 0,
    CONSTRAINT UQ_KhungGio UNIQUE (Ngay, GioBatDau),
    CONSTRAINT CK_KhungGio_Gio     CHECK (GioKetThuc > GioBatDau),
    CONSTRAINT CK_KhungGio_SoCho   CHECK (SoDaDat >= 0 AND SoDaDat <= SucChua)   -- không bao giờ vượt sức chứa
);
GO

/* ---------- LichHen ---------- */
CREATE TABLE LichHen (
    MaLH         INT IDENTITY(1,1) PRIMARY KEY,
    MaKH         INT NOT NULL REFERENCES NguoiDung(MaND),
    MaXe         INT NOT NULL REFERENCES XeMay(MaXe),
    MaKG         INT NOT NULL REFERENCES KhungGio(MaKG),
    ThoiGianTao  DATETIME      NOT NULL DEFAULT GETDATE(),
    GhiChu       NVARCHAR(500) NULL,
    LyDoHuy      NVARCHAR(500) NULL,
    TrangThai    NVARCHAR(20)  NOT NULL,
    CONSTRAINT CK_LichHen_TrangThai CHECK (TrangThai IN
        (N'Chờ xác nhận', N'Đã xác nhận', N'Đã tiếp nhận', N'Đã hủy', N'Không đến'))   -- enum TrangThaiLH
);
-- quan hệ "đăng ký" LichHen 0..* -- 1..* DichVu
CREATE TABLE LichHen_DichVu (
    MaLH INT NOT NULL REFERENCES LichHen(MaLH) ON DELETE CASCADE,
    MaDV INT NOT NULL REFERENCES DichVu(MaDV),
    PRIMARY KEY (MaLH, MaDV)
);
GO

/* ---------- PhieuSuaChua ---------- */
CREATE TABLE PhieuSuaChua (
    MaPhieu           INT IDENTITY(1,1) PRIMARY KEY,
    MaXe              INT NOT NULL REFERENCES XeMay(MaXe),
    MaLH              INT NULL REFERENCES LichHen(MaLH),       -- NULL = khách vãng lai
    MaNVLap           INT NOT NULL REFERENCES NguoiDung(MaND),  -- liên kết "lập"
    MaKTV             INT NOT NULL REFERENCES NguoiDung(MaND),  -- liên kết "phụ trách"
    ThoiGianTiepNhan  DATETIME       NOT NULL DEFAULT GETDATE(),
    SoKmHienTai       INT            NOT NULL,
    TinhTrangBanDau   NVARCHAR(500)  NULL,
    GhiChuKyThuat     NVARCHAR(MAX)  NULL,                    -- nhật ký tiến độ, nối thêm mỗi lần cập nhật
    TrangThai         NVARCHAR(20)   NOT NULL,
    CONSTRAINT CK_Phieu_TrangThai CHECK (TrangThai IN (N'Mới tiếp nhận', N'Đang kiểm tra', N'Chờ khách duyệt',
        N'Đang sửa chữa', N'Chờ phụ tùng', N'Hoàn thành', N'Đã bàn giao'))   -- enum TrangThaiPhieu
);
-- mỗi lịch hẹn được tiếp nhận nhiều nhất 1 lần (bội số 0..1 -- 0..1)
CREATE UNIQUE INDEX UX_Phieu_MaLH ON PhieuSuaChua(MaLH) WHERE MaLH IS NOT NULL;
GO

/* ---------- ChiTietPhieu (hợp thành với PhieuSuaChua) ---------- */
CREATE TABLE ChiTietPhieu (
    MaCT            INT IDENTITY(1,1) PRIMARY KEY,
    MaPhieu         INT NOT NULL REFERENCES PhieuSuaChua(MaPhieu) ON DELETE CASCADE,
    MaDV            INT NULL REFERENCES DichVu(MaDV),
    MaPT            INT NULL REFERENCES PhuTung(MaPT),
    SoLuong         INT           NOT NULL DEFAULT 1,
    DonGia          DECIMAL(18,0) NOT NULL,           -- QĐ07: giá chốt tại thời điểm thêm
    LaPhatSinh      BIT           NOT NULL DEFAULT 0,
    TrangThaiDuyet  NVARCHAR(20)  NOT NULL,
    CONSTRAINT CK_CT_SoLuong   CHECK (SoLuong > 0),
    CONSTRAINT CK_CT_Duyet     CHECK (TrangThaiDuyet IN (N'Không cần duyệt', N'Chờ duyệt', N'Đồng ý', N'Từ chối')),
    -- ràng buộc {xor}: đúng một trong hai (dịch vụ hoặc phụ tùng)
    CONSTRAINT CK_CT_Xor       CHECK ((MaDV IS NOT NULL AND MaPT IS NULL) OR (MaDV IS NULL AND MaPT IS NOT NULL))
);
GO

/* ---------- HoaDon ---------- */
CREATE TABLE HoaDon (
    MaHD          INT IDENTITY(1,1) PRIMARY KEY,
    MaPhieu       INT NOT NULL UNIQUE REFERENCES PhieuSuaChua(MaPhieu),   -- 1 -- 0..1
    MaNVLap       INT NOT NULL REFERENCES NguoiDung(MaND),
    NgayLap       DATETIME      NOT NULL DEFAULT GETDATE(),
    TongTien      DECIMAL(18,0) NOT NULL,
    GiamGia       DECIMAL(18,0) NOT NULL DEFAULT 0,
    ThanhToan     DECIMAL(18,0) NOT NULL,
    PhuongThucTT  NVARCHAR(20)  NOT NULL,
    TrangThai     NVARCHAR(20)  NOT NULL DEFAULT N'Đã thanh toán',
    CONSTRAINT CK_HD_PhuongThuc CHECK (PhuongThucTT IN (N'Tiền mặt', N'Chuyển khoản')),
    CONSTRAINT CK_HD_Tien       CHECK (GiamGia >= 0 AND GiamGia <= TongTien AND ThanhToan = TongTien - GiamGia)
);
GO
PRINT N'Đã tạo xong CSDL QLDatLichXeMay. Tiếp theo chạy file 02_DuLieuMau.sql';
GO
