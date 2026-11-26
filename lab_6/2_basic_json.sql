USE `boardgames_shop`;

SELECT 
    JSON_OBJECT(
        'user_id', `id`,
        'full_name', `full_name`,
        'contact_email', `email`
    ) AS `user_json_data`
FROM 
    `users`
WHERE 
    `id` = 1;
