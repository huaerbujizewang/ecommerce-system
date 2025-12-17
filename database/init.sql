-- 创建数据库
CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

-- 创建商品表
CREATE TABLE IF NOT EXISTS product (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    description TEXT
);

-- 插入几条测试数据
INSERT INTO product (name, price, description) VALUES 
('iPhone 15', 5999.00, 'Apple smartphone'),
('MacBook Pro', 12999.00, 'Apple laptop'),
('Mechanical Keyboard', 300.00, 'Clicky keys');