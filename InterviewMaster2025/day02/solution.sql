SELECT t_prod.toy_id, toy_name
FROM toy_production as t_prod
         INNER JOIN toy_delivery as t_del
                    ON t_prod.toy_id = t_del.toy_id
WHERE delivery_date < CURRENT_DATE