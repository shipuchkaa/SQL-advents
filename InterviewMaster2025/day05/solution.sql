SELECT
    e.elf_name,
    COALESCE(v.return_date::text, 'Still resting') AS return_date
FROM elves e
LEFT JOIN (
    SELECT elf_id, MAX(return_date) AS return_date
    FROM vacations
    GROUP BY elf_id
) v ON v.elf_id = e.elf_id;