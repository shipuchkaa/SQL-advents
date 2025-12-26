SELECT log_id, cocoa_name, location_name
FROM cocoa_logs
         INNER JOIN break_schedule on cocoa_logs.break_id = break_schedule.break_id
         INNER JOIN cocoa_types on cocoa_logs.cocoa_id = cocoa_types.cocoa_id
         INNER JOIN locations on break_schedule.location_id = locations.location_id;