-- Do Chinese brands take sales from other brands?
SELECT * FROM mart.vw_Cannibalisation
ORDER BY dealer_group, sale_year;
