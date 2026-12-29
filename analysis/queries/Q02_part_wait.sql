-- How long do parts take?
SELECT * FROM mart.vw_PartWait
ORDER BY order_year, part_category, is_chinese_brand;
