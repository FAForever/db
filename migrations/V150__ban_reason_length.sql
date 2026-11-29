-- Allow longer ban reasons, e.g. to include replay ids together with the violations in question.
ALTER TABLE `ban`
  MODIFY COLUMN `reason` VARCHAR(1000) COLLATE utf8mb4_unicode_ci NOT NULL;
