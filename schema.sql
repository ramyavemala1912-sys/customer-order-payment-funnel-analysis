-- ============================================================
-- Project  : Customer Order & Payment Funnel Analysis
-- Author   : Ramya Vemala
-- Database : MySQL
-- ============================================================

CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;

DROP TABLE IF EXISTS transactions;

CREATE TABLE transactions (
    transaction_id      VARCHAR(20)     NOT NULL PRIMARY KEY,
    transaction_date    DATETIME        NOT NULL,
    customer_id         VARCHAR(20)     NOT NULL,
    customer_state      VARCHAR(50)     NOT NULL,
    product_category    VARCHAR(50)     NOT NULL,
    payment_method      VARCHAR(30)     NOT NULL,
    amount              DECIMAL(10, 2)  NOT NULL,
    transaction_status  VARCHAR(20)     NOT NULL,
    failure_reason      VARCHAR(100)    DEFAULT NULL,
    device_type         VARCHAR(20)     NOT NULL,
    is_new_customer     TINYINT(1)      NOT NULL
);
