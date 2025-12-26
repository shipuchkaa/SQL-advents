SELECT sum(paper_used_meters) as SUM
FROM holiday_orders
WHERE gift_wrap IS TRUE AND delivery_status = 'Delivered';