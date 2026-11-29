-- Allows moderators to delete game, mod and map reviews.
-- Repeatable migrations run after versioned ones, so the permission is inserted here as well to be able to assign it.
INSERT INTO group_permission (id, technical_name, name_key) VALUES
  (27, 'ADMIN_REVIEW', 'permission_group.admin_review')
ON DUPLICATE KEY UPDATE technical_name = VALUES(technical_name), name_key = VALUES(name_key);

-- Moderation councilor + global moderators
INSERT INTO group_permission_assignment (group_id, permission_id)
    SELECT user_group.id, group_permission.id FROM user_group, group_permission
    WHERE user_group.technical_name IN ('faf_councilor_moderation', 'faf_moderators_global')
    AND group_permission.technical_name = 'ADMIN_REVIEW';
