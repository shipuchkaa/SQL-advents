with all_combi as (SELECT tinsel_id,
                          tinsel_colors.color_name as tinsel_name,
                          light_id,
                          light_colors.color_name  as light_name
                   FROM tinsel_colors
                            CROSS JOIN light_colors)
SELECT concat(tinsel_name, '-', light_name) as variations
FROM all_combi;