--  je calcul le CA TOTAL enutilisant la fonction round pour arrondir la sum de la colonne sales --
-- et je donne le titre total_revenue--

SELECT ROUND(SUM(sales), 2) AS total_revenue
FROM sales_clean;

-- L’entreprise a généré : 282 858 € de bénéfice

SELECT category, SUM(sales)
FROM sales_clean
GROUP BY category;

-- le CA est repartie par plusieurs catégories :
-- Furniture  733 047
-- Office Supplies 703 502
-- Technology	835 900
-- donc la catégories qui génère le plus est la technology


SELECT ROUND(SUM(profit), 2) AS total_profit
FROM sales_clean;

-- le profit total engendré est : 282 858
-- Cela montre que l'entreprise est globalement rentable.

SELECT 
    region,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit
FROM sales_clean
GROUP BY region
ORDER BY revenue DESC;

-- La région West est la première contributrice au chiffre d’affaires et au profit, 
-- ce qui en fait la zone la plus performante.

-- West	713471.45	106021.47
-- East	672194.15	90672.04
-- Central 497800.88	40128.95
-- South	388983.59	46036.00

SELECT 
    category,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales_clean
GROUP BY category
ORDER BY total_profit DESC;

-- la répartition par catégories eest :
-- Technology	145 387
-- Office Supplies	120 489
-- Furniture	16 980
-- on peut conclure que les deux premières catégories sont rentables 
-- Mais Furniture presente une très faible rentabilité malgré sont fort chiffre d'affaire élevé

SELECT SUM(quantity) AS total_quantity
FROM sales_clean;

SELECT category, SUM(quantity)
FROM sales_clean
GROUP BY category;

-- Furniture	7855
-- Office Supplies	21990
-- Technology	6904

-- La catégorie Technology génère un profit élevé malgré un volume de ventes plus faible, 
-- ce qui suggère une valeur unitaire plus élevée ou de meilleures marges. 
-- À l’inverse, Office Supplies vend en grande quantité mais avec une rentabilité moindre par unité.



SELECT 
    category,
    ROUND(SUM(sales)/SUM(quantity), 2) AS avg_price
FROM sales_clean
GROUP BY category;

-- Furniture	93.32
-- Office Supplies	31.99
-- Technology	121.07

-- Analyse du prix moyen par catégorie :

-- La catégorie Technology présente le prix moyen le plus élevé (~121€), 
-- ce qui explique sa forte rentabilité malgré un volume de ventes plus faible.

-- Office Supplies repose sur une stratégie de volume avec un prix moyen faible (~32€).

-- La catégorie Furniture présente une incohérence : malgré un prix moyen élevé (~93€), 
-- la rentabilité reste faible, suggérant un problème de marge ou de politique de remise.


SELECT 
    category,
    ROUND(AVG(discount), 2) AS avg_discount
FROM sales_clean
GROUP BY category;
