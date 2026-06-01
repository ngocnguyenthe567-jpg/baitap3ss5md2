USE md2;

DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(12, 2) NOT NULL
);

-- Thêm dữ liệu mẫu phục vụ kiểm thử các điều kiện truy vấn lồng
INSERT INTO products (product_name, category, price) VALUES
('iPhone 15 Pro Max', 'Điện thoại', 34990000.00),
('Samsung Galaxy S24 Ultra', 'Điện thoại', 29990000.00),
('Oppo Reno 11', 'Điện thoại', 9990000.00),
('MacBook Pro M3', 'Máy tính', 45990000.00),
('Asus ROG Strix', 'Máy tính', 38500000.00),
('HP Pavilion', 'Máy tính', 15000000.00),
('Chuột Logitech G102', 'Phụ kiện', 450000.00),
('Bàn phím AKKO', 'Phụ kiện', 1250000.00);




-- Yêu cầu 1: Hiển thị các sản phẩm có giá cao hơn giá trung bình của tất cả sản phẩm
SELECT 
    product_id, 
    product_name, 
    category, 
    price
FROM products
WHERE price > (
    SELECT AVG(price) 
    FROM products
);


-- Yêu cầu 2: Hiển thị sản phẩm có giá cao nhất trong từng loại sản phẩm (Subquery liên kết)
SELECT 
    p1.product_id, 
    p1.product_name, 
    p1.category, 
    p1.price
FROM products p1
WHERE p1.price = (
    SELECT MAX(p2.price) 
    FROM products p2 
    WHERE p2.category = p1.category
);


-- Yêu cầu 3: Hiển thị các sản phẩm thuộc loại có ít nhất một sản phẩm giá trên 20.000.000
SELECT 
    product_id, 
    product_name, 
    category, 
    price
FROM products
WHERE category IN (
    SELECT DISTINCT category 
    FROM products 
    WHERE price > 20000000.00
);