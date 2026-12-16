BEGIN;

CREATE SCHEMA raw;

-- Customers
CREATE TABLE raw.customers (
    customer_id text,
    customer_unique_id text,
    customer_zip_code_prefix text,
    customer_city text,
    customer_state text
);

INSERT INTO raw.customers VALUES
('c001', 'u001', '01001', 'sao paulo', 'SP'),
('c002', 'u001', '01001', 'sao paulo', 'SP'),
('c003', 'u002', '20001', 'rio de janeiro', 'RJ');

-- Orders
CREATE TABLE raw.orders (
    order_id text,
    customer_id text,
    order_status text,
    order_purchase_timestamp text,
    order_approved_at text,
    order_delivered_carrier_date text,
    order_delivered_customer_date text,
    order_estimated_delivery_date text
);

INSERT INTO raw.orders VALUES
('o001', 'c001', 'delivered',
 '2018-01-01', '2018-01-01', '2018-01-02',
 '2018-01-05', '2018-01-10'),

('o002', 'c002', 'delivered',
 '2018-02-01', '2018-02-01', '2018-02-02',
 '2018-02-12', '2018-02-05'),

('o003', 'c003', 'canceled',
 '2018-03-01', '', '', '', '2018-03-15');

-- Products
CREATE TABLE raw.products (
    product_id text,
    product_category_name text,
    product_name_lenght text,
    product_description_lenght text,
    product_photos_qty text,
    product_weight_g text,
    product_length_cm text,
    product_height_cm text,
    product_width_cm text
);

INSERT INTO raw.products VALUES
('p001', 'informatica_acessorios',
 '25', '100', '2', '500', '20', '10', '15'),
('p002', 'beleza_saude',
 '30', '150', '3', '200', '15', '5', '10');

-- Sellers
CREATE TABLE raw.sellers (
    seller_id text,
    seller_zip_code_prefix text,
    seller_city text,
    seller_state text
);

INSERT INTO raw.sellers VALUES
('s001', '01002', 'sao paulo', 'SP');

-- Order items
CREATE TABLE raw.order_items (
    order_id text,
    order_item_id text,
    product_id text,
    seller_id text,
    shipping_limit_date text,
    price text,
    freight_value text
);

INSERT INTO raw.order_items VALUES
('o001', '1', 'p001', 's001', '2018-01-03', '60', '10'),
('o001', '2', 'p002', 's001', '2018-01-03', '40', '5'),
('o002', '1', 'p002', 's001', '2018-02-03', '30', '5');

-- Payments
CREATE TABLE raw.order_payments (
    order_id text,
    payment_sequential text,
    payment_type text,
    payment_installments text,
    payment_value text
);

INSERT INTO raw.order_payments VALUES
('o001', '1', 'credit_card', '1', '65'),
('o001', '2', 'voucher', '1', '50'),
('o002', '1', 'credit_card', '1', '35');

-- Reviews
CREATE TABLE raw.order_reviews (
    review_id text,
    order_id text,
    review_score text,
    review_comment_title text,
    review_comment_message text,
    review_creation_date text,
    review_answer_timestamp text
);

INSERT INTO raw.order_reviews VALUES
('r001', 'o001', '5', 'Excellent', 'Good delivery',
 '2018-01-06', '2018-01-07'),
('r002', 'o002', '2', 'Late', 'Delayed delivery',
 '2018-02-13', '2018-02-14');

-- Geolocation
CREATE TABLE raw.geolocation (
    geolocation_zip_code_prefix text,
    geolocation_lat text,
    geolocation_lng text,
    geolocation_city text,
    geolocation_state text
);

INSERT INTO raw.geolocation VALUES
('01001', '-23.55', '-46.63', 'sao paulo', 'SP'),
('01001', '-23.56', '-46.64', 'sao paulo', 'SP'),
('01002', '-23.54', '-46.62', 'sao paulo', 'SP'),
('20001', '-22.90', '-43.17', 'rio de janeiro', 'RJ');

-- Category translation
CREATE TABLE raw.category_translation (
    product_category_name text,
    product_category_name_english text
);

INSERT INTO raw.category_translation VALUES
('informatica_acessorios', 'computers_accessories'),
('beleza_saude', 'health_beauty');

COMMIT;