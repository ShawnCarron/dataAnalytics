-- SQL Saturday #01: OR vs IN
-- Write-up: https://datanorthanalytics.ca/notebook/sqlsaturday-01.php
--
-- The Question:
--   Pull payment records for customer accounts 73, 43, 53 and 60,
--   plus any payments over $5.00.
--
-- The Takeaway:
--   Both queries return the same results. The second is easier to read
--   and quicker to write. When you find yourself writing repeated OR
--   clauses, use IN instead.

-- Query #1: repeated OR
SELECT 
	p.customer_id,
	p.rental_id,
	p.amount,
	p.payment_date 
FROM payment p 
WHERE	p.amount >	5
OR p.customer_id = 73
OR p.customer_id = 43
OR p.customer_id = 53 
OR p.customer_id = 60;

-- Query #2: IN
SELECT 
	p.customer_id,
	p.rental_id,
	p.amount,
	p.payment_date 
FROM payment p 
WHERE	p.amount >	5
OR p.customer_id IN	(73,43,53,60);