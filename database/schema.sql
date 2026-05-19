CREATE DATABASE IF NOT EXISTS fertilizer_shop;
USE fertilizer_shop;

CREATE TABLE IF NOT EXISTS users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  role VARCHAR(30) NOT NULL
);

CREATE TABLE IF NOT EXISTS farmers (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(150) NOT NULL,
  phone VARCHAR(20),
  village VARCHAR(150),
  land_acres DECIMAL(10,2),
  current_balance DECIMAL(14,2) DEFAULT 0
);

CREATE TABLE IF NOT EXISTS product_categories (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(150) NOT NULL,
  unit VARCHAR(30),
  price_per_unit DECIMAL(12,2),
  category_id BIGINT NOT NULL,
  CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES product_categories(id)
);

CREATE TABLE IF NOT EXISTS stock (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  product_id BIGINT UNIQUE NOT NULL,
  quantity DECIMAL(14,2) DEFAULT 0,
  CONSTRAINT fk_stock_product FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE IF NOT EXISTS stock_movements (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  product_id BIGINT NOT NULL,
  movement_type VARCHAR(20) NOT NULL,
  quantity DECIMAL(14,2) NOT NULL,
  note VARCHAR(255),
  moved_at DATETIME,
  CONSTRAINT fk_stock_movements_product FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE IF NOT EXISTS credit_vouchers (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  voucher_no VARCHAR(60) UNIQUE NOT NULL,
  farmer_id BIGINT NOT NULL,
  total_product_amount DECIMAL(14,2),
  total_cash_amount DECIMAL(14,2),
  total_credit_amount DECIMAL(14,2),
  created_at DATETIME,
  CONSTRAINT fk_vouchers_farmer FOREIGN KEY (farmer_id) REFERENCES farmers(id)
);

CREATE TABLE IF NOT EXISTS credit_items (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  voucher_id BIGINT NOT NULL,
  type VARCHAR(20) NOT NULL,
  category_id BIGINT NULL,
  product_id BIGINT NULL,
  quantity DECIMAL(14,2),
  price DECIMAL(14,2),
  total DECIMAL(14,2),
  CONSTRAINT fk_items_voucher FOREIGN KEY (voucher_id) REFERENCES credit_vouchers(id),
  CONSTRAINT fk_items_category FOREIGN KEY (category_id) REFERENCES product_categories(id),
  CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE IF NOT EXISTS crop_purchases (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  farmer_id BIGINT NOT NULL,
  crop_name VARCHAR(120) NOT NULL,
  quantity DECIMAL(14,2),
  price_per_kg DECIMAL(14,2),
  total_value DECIMAL(14,2),
  purchase_date DATE,
  CONSTRAINT fk_crop_farmer FOREIGN KEY (farmer_id) REFERENCES farmers(id)
);

CREATE TABLE IF NOT EXISTS interest_records (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  farmer_id BIGINT NOT NULL,
  principal DECIMAL(14,2),
  monthly_rate DECIMAL(8,2),
  months INT,
  interest_amount DECIMAL(14,2),
  calculated_date DATE,
  CONSTRAINT fk_interest_farmer FOREIGN KEY (farmer_id) REFERENCES farmers(id)
);

CREATE TABLE IF NOT EXISTS settlements (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  settlement_no VARCHAR(60) UNIQUE NOT NULL,
  farmer_id BIGINT NOT NULL,
  crop_purchase_id BIGINT,
  credit_deducted DECIMAL(14,2),
  interest_deducted DECIMAL(14,2),
  net_payout DECIMAL(14,2),
  settlement_date DATE,
  CONSTRAINT fk_settlement_farmer FOREIGN KEY (farmer_id) REFERENCES farmers(id),
  CONSTRAINT fk_settlement_crop FOREIGN KEY (crop_purchase_id) REFERENCES crop_purchases(id)
);

INSERT INTO product_categories(name) VALUES
('Fertilizers'), ('Pesticides'), ('Herbicides'), ('Fungicides'), ('Seeds')
ON DUPLICATE KEY UPDATE name = VALUES(name);

INSERT INTO farmers(name, phone, village, land_acres, current_balance)
VALUES ('Ravi Kumar', '9876543210', 'Nandgaon', 4.5, 0)
ON DUPLICATE KEY UPDATE name = VALUES(name);
