-- Allow longer ban reasons, e.g. to include replay ids together with the violations in question.
-- Uses the same type as ban.revoke_reason.
ALTER TABLE `ban`
  MODIFY COLUMN `reason` MEDIUMTEXT COLLATE utf8mb4_unicode_ci NOT NULL;
