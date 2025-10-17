-- Loại tài khoản của cashier --
CREATE USER 'cashier1'@'localhost' IDENTIFIED BY '123456';

GRANT SELECT ON QLCH.HangHoa TO 'cashier1'@'localhost';
GRANT SELECT, INSERT ON QLCH.HoaDon TO 'cashier1'@'localhost';
GRANT SELECT, INSERT ON QLCH.ChiTietHoaDon TO 'cashier1'@'localhost';
GRANT SELECT, INSERT ON QLCH.KhachHang TO 'cashier1'@'localhost';

FLUSH PRIVILEGES;

-- Loại tài khoản của quản lí kho --
CREATE USER 'inventory1'@'localhost' IDENTIFIED BY '123456';

GRANT SELECT, INSERT, UPDATE ON QLCH.HangHoa TO 'inventory1'@'localhost';
GRANT SELECT, INSERT ON QLCH.NhaCungCap TO 'inventory1'@'localhost';
GRANT SELECT, INSERT ON QLCH.LoHang TO 'inventory1'@'localhost';
GRANT SELECT, INSERT ON QLCH.PhieuNhap TO 'inventory1'@'localhost';
GRANT SELECT, INSERT ON QLCH.ChiTietPhieuNhap TO 'inventory1'@'localhost';
GRANT SELECT, INSERT ON QLCH.PhieuXuat TO 'inventory1'@'localhost';
GRANT SELECT, INSERT ON QLCH.ChiTietPhieuXuat TO 'inventory1'@'localhost';

FLUSH PRIVILEGES;

-- Loại tài khoản của admin --
CREATE USER 'admin1'@'localhost' IDENTIFIED BY 'admin123';

GRANT ALL PRIVILEGES ON QLCH.* TO 'admin1'@'localhost' WITH GRANT OPTION;

FLUSH PRIVILEGES;

