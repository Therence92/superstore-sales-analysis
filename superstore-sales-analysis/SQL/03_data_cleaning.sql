-- je Crée une nouvelle table appelée sales_clean à partir de la requete sales_row en apportant des transformation sur les dates afin de bien veiller au respect des formats--

CREATE TABLE sales_clean AS
SELECT
    row_id,
    order_id,
    STR_TO_DATE(order_date, '%m/%d/%Y') AS order_date,
    STR_TO_DATE(ship_date, '%m/%d/%Y') AS ship_date,
    ship_mode,
    customer_id,
    customer_name,
    segment,
    country,
    city,
    state,
    postal_code,
    region,
    product_id,
    category,
    sub_category,
    product_name,
    sales,
    quantity,
    discount,
    profit
FROM sales_raw;

-- le resultat montre qu'il y a 9694 lignes , donc tout est bien importer et surtout sans doublons--