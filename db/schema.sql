CREATE DATABASE IF NOT EXISTS rental_space_db;
USE rental_space_db;

CREATE TABLE IF NOT EXISTS mat_bang (
    ma_mat_bang VARCHAR(10) PRIMARY KEY,
    dien_tich DOUBLE NOT NULL,
    trang_thai VARCHAR(20) NOT NULL,
    tang INT NOT NULL,
    loai_mat_bang VARCHAR(50) NOT NULL,
    mo_ta_chi_tiet TEXT,
    gia_cho_thue DOUBLE NOT NULL,
    ngay_bat_dau DATE NOT NULL,
    ngay_ket_thuc DATE NOT NULL
);

-- Sample Data
INSERT INTO mat_bang (ma_mat_bang, dien_tich, trang_thai, tang, loai_mat_bang, mo_ta_chi_tiet, gia_cho_thue, ngay_bat_dau, ngay_ket_thuc)
VALUES 
('MB001', 100, 'Trống', 2, 'Văn phòng chia sẻ', 'Mặt bằng đẹp', 2000000, '2023-01-01', '2024-01-01'),
('MB002', 240, 'Trống', 5, 'Văn phòng trọn gói', 'Mặt bằng rộng', 5000000, '2023-05-01', '2024-05-01');
