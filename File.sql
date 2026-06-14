CREATE SCHEMA ss12_bai4;

CREATE TABLE ss12_bai4.products (
                                    product_id SERIAL PRIMARY KEY,
                                    name VARCHAR(50) NOT NULL,
                                    price NUMERIC(10,2) NOT NULL CHECK (price > 0),
                                    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE ss12_bai4.orders (
                                  order_id SERIAL PRIMARY KEY,
                                  product_id INT REFERENCES ss12_bai4.products(product_id),
                                  quantity INT NOT NULL CHECK (quantity > 0),
                                  total_amount NUMERIC(10,2)
);

INSERT INTO ss12_bai4.products(name, price, stock)
VALUES
    ('Laptop', 15000000, 10),
    ('Mouse', 300000, 20),
    ('Keyboard', 800000, 15);

CREATE OR REPLACE FUNCTION calculate_total_amount()
    RETURNS TRIGGER
AS $$
DECLARE
    product_price NUMERIC(10,2);
BEGIN
    SELECT price
    INTO product_price
    FROM ss12_bai4.products
    WHERE product_id = NEW.product_id;

    NEW.total_amount := NEW.quantity * product_price;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_calculate_total_amount
    BEFORE INSERT
    ON ss12_bai4.orders
    FOR EACH ROW
EXECUTE FUNCTION calculate_total_amount();

INSERT INTO ss12_bai4.orders(product_id, quantity)
VALUES
    (1, 2),
    (2, 5),
    (3, 3);

SELECT * FROM ss12_bai4.products;

SELECT * FROM ss12_bai4.orders;