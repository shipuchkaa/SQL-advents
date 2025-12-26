SELECT lower(item_name) as item_name, lower(color) as color
FROM winter_clothing
WHERE item_name ~* 'sweater';