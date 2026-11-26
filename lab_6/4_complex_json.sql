USE `boardgames_shop`;

SELECT 
    JSON_OBJECT(
        'client_name', u.`full_name`,
        'client_email', u.`email`,
        'orders_history', JSON_ARRAYAGG(
            JSON_OBJECT(
                'order_id', o.`id`,
                'status', o.`status`,
                'date', o.`created_at`
            )
        )
    ) AS `client_full_data`
FROM 
    `users` AS u
JOIN 
    `orders` AS o ON u.`id` = o.`user_id`
WHERE 
    u.`id` = 2
GROUP BY 
    u.`id`;
