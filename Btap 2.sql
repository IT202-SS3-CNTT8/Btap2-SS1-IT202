CREATE DATABASE dtb_ss03_bt02;
USE dtb_ss03_bt02;

-- 1. Tạo bảng sản phẩm
CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);

-- 2. Chèn dữ liệu mẫu (Gồm cả Điện tử và Thực phẩm)
INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- 3. ĐOẠN CODE GÂY HỎNG DỮ LIỆU (lỗi của thực tập sinh)
-- Hãy phân tích xem tại sao Tên này lại làm "bay màu lợi nhuận của siêu thị?"
SET SQL_SAFE_UPDATES = 0;
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';
-- Lỗi ở đây không sử dụng where chỉ đến danh mục được yêu cầu giảm giá. Nếu không sử dụng where hệ thống sẽ tự hiểu giảm toàn bộ giá của tấ cả sản phẩm
-- dòng này sau đoạn code trên
