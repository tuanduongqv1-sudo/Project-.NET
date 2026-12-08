/* =====================================================================
   Script 2/2: Dữ liệu mẫu để demo
   - Mật khẩu của TẤT CẢ tài khoản mẫu: 123456
   - Ngày tháng tính theo ngày chạy script, nên chạy lại script này
     vào sáng hôm bảo vệ để có dữ liệu "hôm nay" mới.
   ===================================================================== */
USE QLDatLichXeMay;
GO
SET NOCOUNT ON;

-- Xóa dữ liệu cũ (theo thứ tự khóa ngoại) để chạy lại nhiều lần được.
-- Chỉ đặt lại bộ đếm IDENTITY khi bảng đã từng có dữ liệu (để mã luôn bắt đầu từ 1).
DELETE FROM HoaDon;          IF (SELECT last_value FROM sys.identity_columns WHERE object_id = OBJECT_ID('HoaDon')) IS NOT NULL
    DBCC CHECKIDENT ('HoaDon', RESEED, 0) WITH NO_INFOMSGS;
DELETE FROM ChiTietPhieu;    IF (SELECT last_value FROM sys.identity_columns WHERE object_id = OBJECT_ID('ChiTietPhieu')) IS NOT NULL
    DBCC CHECKIDENT ('ChiTietPhieu', RESEED, 0) WITH NO_INFOMSGS;
DELETE FROM PhieuSuaChua;    IF (SELECT last_value FROM sys.identity_columns WHERE object_id = OBJECT_ID('PhieuSuaChua')) IS NOT NULL
    DBCC CHECKIDENT ('PhieuSuaChua', RESEED, 0) WITH NO_INFOMSGS;
DELETE FROM LichHen_DichVu;
DELETE FROM LichHen;         IF (SELECT last_value FROM sys.identity_columns WHERE object_id = OBJECT_ID('LichHen')) IS NOT NULL
    DBCC CHECKIDENT ('LichHen', RESEED, 0) WITH NO_INFOMSGS;
DELETE FROM KhungGio;        IF (SELECT last_value FROM sys.identity_columns WHERE object_id = OBJECT_ID('KhungGio')) IS NOT NULL
    DBCC CHECKIDENT ('KhungGio', RESEED, 0) WITH NO_INFOMSGS;
DELETE FROM XeMay;           IF (SELECT last_value FROM sys.identity_columns WHERE object_id = OBJECT_ID('XeMay')) IS NOT NULL
    DBCC CHECKIDENT ('XeMay', RESEED, 0) WITH NO_INFOMSGS;
DELETE FROM PhuTung;         IF (SELECT last_value FROM sys.identity_columns WHERE object_id = OBJECT_ID('PhuTung')) IS NOT NULL
    DBCC CHECKIDENT ('PhuTung', RESEED, 0) WITH NO_INFOMSGS;
DELETE FROM DichVu;          IF (SELECT last_value FROM sys.identity_columns WHERE object_id = OBJECT_ID('DichVu')) IS NOT NULL
    DBCC CHECKIDENT ('DichVu', RESEED, 0) WITH NO_INFOMSGS;
DELETE FROM NguoiDung;       IF (SELECT last_value FROM sys.identity_columns WHERE object_id = OBJECT_ID('NguoiDung')) IS NOT NULL
    DBCC CHECKIDENT ('NguoiDung', RESEED, 0) WITH NO_INFOMSGS;
GO

DECLARE @mk CHAR(64) = CONVERT(CHAR(64), HASHBYTES('SHA2_256', '123456'), 2);

/* ---------- Người dùng: MaND 1..7 ---------- */
INSERT INTO NguoiDung (HoTen, SoDienThoai, Email, MatKhauHash, VaiTro, DiaChi) VALUES
 (N'Nguyễn Văn An',  '0901000001', 'an.kh@gmail.com',     @mk, N'Khách hàng',    N'Số 12 Hoàng Quốc Việt, Cầu Giấy, Hà Nội'),  -- 1
 (N'Trần Thị Bình',  '0901000002', 'binh.kh@gmail.com',   @mk, N'Khách hàng',    N'45 Nguyễn Trãi, Thanh Xuân, Hà Nội'),       -- 2
 (N'Lê Thu Hà',      '0902000001', 'ha.tiepnhan@xm.vn',   @mk, N'Tiếp nhận',     NULL),                                         -- 3
 (N'Phạm Minh Tuấn', '0903000001', 'tuan.ktv@xm.vn',      @mk, N'Kỹ thuật viên', NULL),                                         -- 4
 (N'Hoàng Đức Long', '0903000002', 'long.ktv@xm.vn',      @mk, N'Kỹ thuật viên', NULL),                                         -- 5
 (N'Đỗ Quang Huy',   '0904000001', 'huy.quanly@xm.vn',    @mk, N'Quản lý',       NULL),                                         -- 6
 (N'Vũ Thanh Mai',   '0901000003', NULL,                  @mk, N'Khách hàng',    N'8 Lê Văn Lương, Đống Đa, Hà Nội');          -- 7

/* ---------- Xe máy: MaXe 1..4 ---------- */
INSERT INTO XeMay (BienSo, HangXe, DongXe, NamSanXuat, SoKm, MaKH) VALUES
 ('29A1-123.45', N'Honda',  N'Vision',   2021, 15200, 1),   -- 1
 ('29B1-678.90', N'Yamaha', N'Exciter',  2019, 32100, 1),   -- 2
 ('30F1-246.80', N'Honda',  N'SH 125i',  2022,  8700, 2),   -- 3
 ('29C1-135.79', N'Honda',  N'Wave Alpha', 2018, 45600, 7); -- 4

/* ---------- Dịch vụ: MaDV 1..8 ---------- */
INSERT INTO DichVu (TenDV, NhomDV, MoTa, ThoiGianDuKien, DonGia) VALUES
 (N'Thay dầu máy',              N'Bảo dưỡng', N'Thay dầu máy và kiểm tra lọc dầu',      20,  120000),
 (N'Bảo dưỡng định kỳ',         N'Bảo dưỡng', N'Kiểm tra tổng quát, vệ sinh, siết ốc',  60,  250000),
 (N'Vệ sinh kim phun, buồng đốt', N'Bảo dưỡng', N'Vệ sinh kim phun xăng điện tử',     45,  200000),
 (N'Thay má phanh',             N'Sửa chữa',  N'Thay má phanh trước hoặc sau',          30,   80000),
 (N'Thay lốp',                  N'Sửa chữa',  N'Công thay lốp (chưa gồm lốp)',          20,   50000),
 (N'Sửa hệ thống điện',         N'Sửa chữa',  N'Kiểm tra, sửa đèn, còi, đề',            60,  150000),
 (N'Rửa xe, phủ bóng',          N'Chăm sóc',  N'Rửa xe và phủ bóng sơn',                30,   60000),
 (N'Kiểm tra xe trước chuyến đi', N'Bảo dưỡng', N'Kiểm tra phanh, lốp, đèn, xích',   30,  100000);
-- 1 dịch vụ ngừng áp dụng để minh họa QĐ08
INSERT INTO DichVu (TenDV, NhomDV, MoTa, ThoiGianDuKien, DonGia, TrangThai) VALUES
 (N'Đánh bóng dàn áo (gói cũ)', N'Chăm sóc', N'Đã thay bằng gói rửa xe, phủ bóng', 60, 180000, N'Ngừng áp dụng');

/* ---------- Phụ tùng: MaPT 1..5 ---------- */
INSERT INTO PhuTung (TenPT, DonViTinh, DonGia) VALUES
 (N'Má phanh trước Honda',   N'Bộ',   150000),
 (N'Lốp sau Michelin 90/90', N'Chiếc', 650000),
 (N'Bugi NGK',               N'Chiếc',  70000),
 (N'Ắc quy GS 12V-5Ah',      N'Chiếc', 450000),
 (N'Lọc gió',                N'Chiếc', 110000);

/* ---------- Khung giờ: từ 20 ngày trước đến 14 ngày sau, 8:00 - 17:00, mỗi khung 60 phút (QĐ01) ---------- */
DECLARE @homNay DATE = CAST(GETDATE() AS DATE);
DECLARE @d INT = -20, @h INT;
WHILE @d <= 14
BEGIN
    SET @h = 8;
    WHILE @h <= 16
    BEGIN
        INSERT INTO KhungGio (Ngay, GioBatDau, GioKetThuc, SucChua)
        VALUES (DATEADD(DAY, @d, @homNay),
                TIMEFROMPARTS(@h, 0, 0, 0, 0),
                TIMEFROMPARTS(@h + 1, 0, 0, 0, 0),
                2);                                   -- mặc định = số kỹ thuật viên (2)
        SET @h = @h + 1;
    END
    SET @d = @d + 1;
END

/* Hàm nhỏ để lấy mã khung giờ: (số ngày lệch so với hôm nay, giờ bắt đầu) */
DECLARE @kg INT;

/* ---------- Lịch hẹn & phiếu trong QUÁ KHỨ (để có dữ liệu thống kê UC15) ---------- */
DECLARE @lh INT, @ph INT;
DECLARE @lichCu TABLE (STT INT IDENTITY, NgayLech INT, Gio INT, MaKH INT, MaXe INT, KetQua NVARCHAR(20), MaDV1 INT, MaDV2 INT);
INSERT INTO @lichCu (NgayLech, Gio, MaKH, MaXe, KetQua, MaDV1, MaDV2) VALUES
 (-18,  9, 1, 1, N'Đã tiếp nhận', 1, 2),
 (-15, 10, 2, 3, N'Đã tiếp nhận', 2, 7),
 (-12,  8, 1, 2, N'Đã tiếp nhận', 1, 4),
 (-10, 14, 7, 4, N'Đã tiếp nhận', 6, NULL),
 ( -9, 15, 2, 3, N'Đã hủy',       7, NULL),
 ( -7,  9, 1, 1, N'Không đến',    8, NULL),
 ( -5, 10, 7, 4, N'Đã tiếp nhận', 1, 3),
 ( -3, 13, 2, 3, N'Đã tiếp nhận', 2, NULL),
 ( -2,  8, 1, 2, N'Đã tiếp nhận', 1, 7);

DECLARE @i INT = 1, @n INT = (SELECT COUNT(*) FROM @lichCu);
DECLARE @ngayLech INT, @gio INT, @kh INT, @xe INT, @kq NVARCHAR(20), @dv1 INT, @dv2 INT, @ngay DATETIME, @ktv INT;
WHILE @i <= @n
BEGIN
    SELECT @ngayLech = NgayLech, @gio = Gio, @kh = MaKH, @xe = MaXe, @kq = KetQua, @dv1 = MaDV1, @dv2 = MaDV2
    FROM @lichCu WHERE STT = @i;
    SELECT @kg = MaKG FROM KhungGio WHERE Ngay = DATEADD(DAY, @ngayLech, @homNay) AND GioBatDau = TIMEFROMPARTS(@gio,0,0,0,0);
    SET @ngay = DATEADD(HOUR, @gio, CAST(DATEADD(DAY, @ngayLech, @homNay) AS DATETIME));

    INSERT INTO LichHen (MaKH, MaXe, MaKG, ThoiGianTao, TrangThai, LyDoHuy)
    VALUES (@kh, @xe, @kg, DATEADD(DAY, -2, @ngay), @kq, CASE WHEN @kq = N'Đã hủy' THEN N'Bận việc đột xuất' END);
    SET @lh = SCOPE_IDENTITY();
    INSERT INTO LichHen_DichVu (MaLH, MaDV) VALUES (@lh, @dv1);
    IF @dv2 IS NOT NULL INSERT INTO LichHen_DichVu (MaLH, MaDV) VALUES (@lh, @dv2);

    IF @kq = N'Đã tiếp nhận'
    BEGIN
        SET @ktv = CASE WHEN @i % 2 = 0 THEN 4 ELSE 5 END;
        INSERT INTO PhieuSuaChua (MaXe, MaLH, MaNVLap, MaKTV, ThoiGianTiepNhan, SoKmHienTai, TinhTrangBanDau, GhiChuKyThuat, TrangThai)
        SELECT @xe, @lh, 3, @ktv, DATEADD(MINUTE, 5, @ngay), SoKm, N'Xe hoạt động bình thường', N'Đã hoàn tất các hạng mục', N'Đã bàn giao'
        FROM XeMay WHERE MaXe = @xe;
        SET @ph = SCOPE_IDENTITY();
        INSERT INTO ChiTietPhieu (MaPhieu, MaDV, SoLuong, DonGia, LaPhatSinh, TrangThaiDuyet)
        SELECT @ph, MaDV, 1, DonGia, 0, N'Không cần duyệt' FROM DichVu WHERE MaDV IN (@dv1, @dv2);
        -- một vài phiếu có phụ tùng phát sinh đã được khách đồng ý
        IF @dv1 = 1 AND @i % 3 = 0
            INSERT INTO ChiTietPhieu (MaPhieu, MaPT, SoLuong, DonGia, LaPhatSinh, TrangThaiDuyet)
            SELECT @ph, 3, 1, DonGia, 1, N'Đồng ý' FROM PhuTung WHERE MaPT = 3;
        INSERT INTO HoaDon (MaPhieu, MaNVLap, NgayLap, TongTien, GiamGia, ThanhToan, PhuongThucTT)
        SELECT @ph, 3, DATEADD(HOUR, 2, @ngay), SUM(SoLuong * DonGia), 0, SUM(SoLuong * DonGia),
               CASE WHEN @i % 2 = 0 THEN N'Chuyển khoản' ELSE N'Tiền mặt' END
        FROM ChiTietPhieu WHERE MaPhieu = @ph AND TrangThaiDuyet IN (N'Không cần duyệt', N'Đồng ý');
    END
    SET @i = @i + 1;
END

/* ---------- Dữ liệu ĐANG XỬ LÝ để demo từng chức năng ---------- */
-- (a) Lịch "Chờ xác nhận" ngày mai 9:00 -> demo UC07 Xác nhận / Từ chối
SELECT @kg = MaKG FROM KhungGio WHERE Ngay = DATEADD(DAY, 1, @homNay) AND GioBatDau = '09:00';
INSERT INTO LichHen (MaKH, MaXe, MaKG, GhiChu, TrangThai) VALUES (2, 3, @kg, N'Xe hơi rung khi chạy nhanh', N'Chờ xác nhận');
SET @lh = SCOPE_IDENTITY();
INSERT INTO LichHen_DichVu VALUES (@lh, 2), (@lh, 6);

-- (b) Lịch "Đã xác nhận" ngày kia 14:00 của khách An -> demo UC05 Hủy / Đổi lịch
SELECT @kg = MaKG FROM KhungGio WHERE Ngay = DATEADD(DAY, 2, @homNay) AND GioBatDau = '14:00';
INSERT INTO LichHen (MaKH, MaXe, MaKG, TrangThai) VALUES (1, 1, @kg, N'Đã xác nhận');
SET @lh = SCOPE_IDENTITY();
INSERT INTO LichHen_DichVu VALUES (@lh, 1);

-- (e) Lịch "Đã xác nhận" HÔM NAY của khách Bình -> demo UC08 tiếp nhận xe theo lịch hẹn.
--     Khung giờ = giờ kế tiếp (8h..16h). Lưu ý QĐ05: quá giờ hẹn 30 phút lịch sẽ tự chuyển "Không đến",
--     nên hãy chạy lại script này ngay trước buổi demo.
DECLARE @gioDemo INT = DATEPART(HOUR, GETDATE()) + 1;
IF @gioDemo < 8  SET @gioDemo = 8;
IF @gioDemo > 16 SET @gioDemo = 16;
SELECT @kg = MaKG FROM KhungGio WHERE Ngay = @homNay AND GioBatDau = TIMEFROMPARTS(@gioDemo, 0, 0, 0, 0);
INSERT INTO LichHen (MaKH, MaXe, MaKG, GhiChu, TrangThai) VALUES (2, 3, @kg, N'Thay dầu, kiểm tra phanh', N'Đã xác nhận');
SET @lh = SCOPE_IDENTITY();
INSERT INTO LichHen_DichVu VALUES (@lh, 1), (@lh, 4);

-- (c) Phiếu "Đang sửa chữa" của KTV Tuấn -> demo UC09 cập nhật tiến độ / đề xuất phát sinh
INSERT INTO PhieuSuaChua (MaXe, MaLH, MaNVLap, MaKTV, ThoiGianTiepNhan, SoKmHienTai, TinhTrangBanDau, TrangThai)
VALUES (2, NULL, 3, 4, DATEADD(HOUR, -3, GETDATE()), 32150, N'Phanh trước kêu, đèn pha chập chờn', N'Đang sửa chữa');
SET @ph = SCOPE_IDENTITY();
INSERT INTO ChiTietPhieu (MaPhieu, MaDV, SoLuong, DonGia, LaPhatSinh, TrangThaiDuyet)
SELECT @ph, MaDV, 1, DonGia, 0, N'Không cần duyệt' FROM DichVu WHERE MaDV IN (4, 6);

-- (d) Phiếu "Hoàn thành" của xe khách Mai -> demo UC11 lập hóa đơn
INSERT INTO PhieuSuaChua (MaXe, MaLH, MaNVLap, MaKTV, ThoiGianTiepNhan, SoKmHienTai, TinhTrangBanDau, GhiChuKyThuat, TrangThai)
VALUES (4, NULL, 3, 5, DATEADD(HOUR, -5, GETDATE()), 45650, N'Xe khó nổ máy buổi sáng', N'Đã thay bugi, vệ sinh kim phun', N'Hoàn thành');
SET @ph = SCOPE_IDENTITY();
INSERT INTO ChiTietPhieu (MaPhieu, MaDV, SoLuong, DonGia, LaPhatSinh, TrangThaiDuyet)
SELECT @ph, MaDV, 1, DonGia, 0, N'Không cần duyệt' FROM DichVu WHERE MaDV IN (2, 3);
INSERT INTO ChiTietPhieu (MaPhieu, MaPT, SoLuong, DonGia, LaPhatSinh, TrangThaiDuyet)
SELECT @ph, MaPT, 1, DonGia, 1, N'Đồng ý' FROM PhuTung WHERE MaPT = 3;
INSERT INTO ChiTietPhieu (MaPhieu, MaPT, SoLuong, DonGia, LaPhatSinh, TrangThaiDuyet)
SELECT @ph, MaPT, 1, DonGia, 1, N'Từ chối' FROM PhuTung WHERE MaPT = 4;   -- bị từ chối -> không tính tiền (QĐ06)

/* ---------- Tính lại số chỗ đã đặt của từng khung giờ ---------- */
UPDATE k SET SoDaDat = ISNULL(x.SoLich, 0)
FROM KhungGio k
LEFT JOIN (SELECT MaKG, COUNT(*) AS SoLich FROM LichHen
           WHERE TrangThai IN (N'Chờ xác nhận', N'Đã xác nhận', N'Đã tiếp nhận')
           GROUP BY MaKG) x ON x.MaKG = k.MaKG;

PRINT N'Đã nhập dữ liệu mẫu. Mật khẩu mọi tài khoản: 123456';
SELECT MaND, HoTen, SoDienThoai AS TaiKhoan, VaiTro FROM NguoiDung;
GO
