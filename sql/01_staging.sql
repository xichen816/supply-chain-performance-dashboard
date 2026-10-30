--
-- PostgreSQL database dump
--

\restrict n8cm0Mdv4W7n55PkfoSSEfWgdBmJYvujdZgGHiSpc2colfTfJn5rtIttz3LRUpN

-- Dumped from database version 18.6 (Homebrew)
-- Dumped by pg_dump version 18.6 (Homebrew)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: raw_orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.raw_orders (
    type text,
    days_for_shipping_real bigint,
    days_for_shipment_scheduled bigint,
    benefit_per_order double precision,
    sales_per_customer double precision,
    delivery_status text,
    late_delivery_risk bigint,
    category_id bigint,
    category_name text,
    customer_city text,
    customer_country text,
    customer_email text,
    customer_fname text,
    customer_id bigint,
    customer_lname text,
    customer_password text,
    customer_segment text,
    customer_state text,
    customer_street text,
    customer_zipcode double precision,
    department_id bigint,
    department_name text,
    latitude double precision,
    longitude double precision,
    market text,
    order_city text,
    order_country text,
    order_customer_id bigint,
    order_date_dateorders text,
    order_id bigint,
    order_item_cardprod_id bigint,
    order_item_discount double precision,
    order_item_discount_rate double precision,
    order_item_id bigint,
    order_item_product_price double precision,
    order_item_profit_ratio double precision,
    order_item_quantity bigint,
    sales double precision,
    order_item_total double precision,
    order_profit_per_order double precision,
    order_region text,
    order_state text,
    order_status text,
    order_zipcode double precision,
    product_card_id bigint,
    product_category_id bigint,
    product_description double precision,
    product_image text,
    product_name text,
    product_price double precision,
    product_status bigint,
    shipping_date_dateorders text,
    shipping_mode text
);


--
-- PostgreSQL database dump complete
--

\unrestrict n8cm0Mdv4W7n55PkfoSSEfWgdBmJYvujdZgGHiSpc2colfTfJn5rtIttz3LRUpN

