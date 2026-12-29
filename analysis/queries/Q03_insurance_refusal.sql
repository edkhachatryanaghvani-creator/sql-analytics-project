-- Which brands are hard to insure?
SELECT * FROM mart.vw_InsuranceRefusal
ORDER BY refusal_rate DESC;
