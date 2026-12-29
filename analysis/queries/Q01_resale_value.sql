-- Do Chinese cars lose value faster?
SELECT * FROM mart.vw_ResaleValue
ORDER BY age_years, is_chinese_brand;
