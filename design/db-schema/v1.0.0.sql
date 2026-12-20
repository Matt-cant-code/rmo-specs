-- Habilin LT2 Procedure 6; proposed MVP schema, 2026-11-23.
-- Apply as the Supabase postgres/database owner, never through a client.
-- Rerunnable bootstrap for an EMPTY or IDENTICAL schema; not a drift repair tool.
-- Confirmed vsu.edu.ph domain is seeded; no administrator is seeded. See README.md.
BEGIN;

CREATE SCHEMA IF NOT EXISTS habilin_private;
REVOKE ALL ON SCHEMA habilin_private FROM PUBLIC, anon, authenticated;

DO $$ BEGIN
  CREATE TYPE habilin_private.member_role AS ENUM ('member', 'moderator', 'administrator');
EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN
  CREATE TYPE habilin_private.experience_status AS ENUM ('draft', 'pending', 'published', 'rejected', 'hidden');
EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN
  CREATE TYPE habilin_private.work_mode AS ENUM ('onsite', 'hybrid', 'remote');
EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN
  CREATE TYPE habilin_private.report_status AS ENUM ('open', 'resolved', 'dismissed');
EXCEPTION WHEN duplicate_object THEN NULL; END $$;

CREATE TABLE IF NOT EXISTS habilin_private.allowed_email_domain (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  uuid uuid NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  domain text NOT NULL UNIQUE CHECK (domain = lower(domain) AND domain !~ '[@[:space:]]' AND position('.' IN domain) > 0),
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz
);

-- Confirmed by the founder; rerunning never reactivates a deliberately disabled domain.
INSERT INTO habilin_private.allowed_email_domain (domain) VALUES ('vsu.edu.ph') ON CONFLICT (domain) DO NOTHING;

CREATE TABLE IF NOT EXISTS habilin_private.member (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  uuid uuid NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  user_uuid uuid NOT NULL UNIQUE,
  role habilin_private.member_role NOT NULL DEFAULT 'member',
  privacy_notice_version text NOT NULL CHECK (length(privacy_notice_version) BETWEEN 1 AND 50),
  community_guidelines_version text NOT NULL CHECK (length(community_guidelines_version) BETWEEN 1 AND 50),
  accepted_at timestamptz NOT NULL DEFAULT now(),
  suspended_at timestamptz,
  guideline_hits integer NOT NULL DEFAULT 0 CHECK (guideline_hits >= 0),
  created_by uuid NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz,
  CHECK (created_by = user_uuid)
);

CREATE TABLE IF NOT EXISTS habilin_private.company (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  uuid uuid NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  name text NOT NULL CHECK (length(btrim(name)) BETWEEN 1 AND 160),
  city text CHECK (length(city) <= 120),
  description text NOT NULL DEFAULT '' CHECK (length(description) <= 2000),
  created_by uuid NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz
);
CREATE UNIQUE INDEX IF NOT EXISTS uq_company_live_name_city
  ON habilin_private.company (lower(btrim(name)), lower(coalesce(btrim(city), '')))
  WHERE archived_at IS NULL;

CREATE TABLE IF NOT EXISTS habilin_private.experience (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  uuid uuid NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  company_uuid uuid NOT NULL,
  internship_year smallint NOT NULL CHECK (internship_year BETWEEN 2000 AND 2100),
  work_mode habilin_private.work_mode NOT NULL,
  role_title text NOT NULL CHECK (length(btrim(role_title)) BETWEEN 1 AND 120),
  title text NOT NULL CHECK (length(btrim(title)) BETWEEN 1 AND 160),
  experience_text text NOT NULL CHECK (length(btrim(experience_text)) BETWEEN 1 AND 6000),
  preparation_tips text NOT NULL CHECK (length(btrim(preparation_tips)) BETWEEN 1 AND 4000),
  overall_rating smallint NOT NULL CHECK (overall_rating BETWEEN 1 AND 5),
  is_anonymous boolean NOT NULL DEFAULT true,
  author_display_name text,
  status habilin_private.experience_status NOT NULL DEFAULT 'draft',
  submitted_at timestamptz,
  published_at timestamptz,
  reviewed_by uuid,
  reviewed_at timestamptz,
  moderation_reason text CHECK (length(moderation_reason) <= 1000),
  guideline_hit_recorded boolean NOT NULL DEFAULT false,
  created_by uuid NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz,
  CHECK ((is_anonymous AND author_display_name IS NULL) OR
         (NOT is_anonymous AND author_display_name IS NOT NULL AND length(btrim(author_display_name)) BETWEEN 1 AND 80)),
  CHECK (status <> 'published' OR (published_at IS NOT NULL AND reviewed_by IS NOT NULL))
);
-- One author gets one live company rating, even across several OJT periods.
CREATE UNIQUE INDEX IF NOT EXISTS uq_experience_live_author_company
  ON habilin_private.experience (created_by, company_uuid) WHERE archived_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_experience_company_uuid
  ON habilin_private.experience (company_uuid, status, updated_at) WHERE archived_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_experience_created_by
  ON habilin_private.experience (created_by, updated_at);
CREATE INDEX IF NOT EXISTS idx_experience_review_queue
  ON habilin_private.experience (submitted_at) WHERE status = 'pending' AND archived_at IS NULL;

CREATE TABLE IF NOT EXISTS habilin_private.report (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  uuid uuid NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  experience_uuid uuid NOT NULL,
  reason text NOT NULL CHECK (reason IN ('privacy', 'harassment', 'misinformation', 'spam', 'other')),
  details text NOT NULL DEFAULT '' CHECK (length(details) <= 1000),
  status habilin_private.report_status NOT NULL DEFAULT 'open',
  resolved_by uuid,
  resolved_at timestamptz,
  resolution_note text CHECK (length(resolution_note) <= 1000),
  created_by uuid NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz,
  CHECK (status = 'open' OR (resolved_by IS NOT NULL AND resolved_at IS NOT NULL))
);
CREATE UNIQUE INDEX IF NOT EXISTS uq_report_open_author_experience
  ON habilin_private.report (created_by, experience_uuid)
  WHERE status = 'open' AND archived_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_report_experience_uuid ON habilin_private.report (experience_uuid);
CREATE INDEX IF NOT EXISTS idx_report_queue ON habilin_private.report (status, created_at) WHERE archived_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_member_user_uuid ON habilin_private.member (user_uuid) WHERE archived_at IS NULL;

-- No client can access private tables, even if this schema is accidentally exposed.
ALTER TABLE habilin_private.allowed_email_domain ENABLE ROW LEVEL SECURITY;
ALTER TABLE habilin_private.member ENABLE ROW LEVEL SECURITY;
ALTER TABLE habilin_private.company ENABLE ROW LEVEL SECURITY;
ALTER TABLE habilin_private.experience ENABLE ROW LEVEL SECURITY;
ALTER TABLE habilin_private.report ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON ALL TABLES IN SCHEMA habilin_private FROM PUBLIC, anon, authenticated;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA habilin_private FROM PUBLIC, anon, authenticated;

-- Fail closed: check canonical Auth data on EVERY request, not editable JWT metadata.
CREATE OR REPLACE FUNCTION habilin_private.verified_user()
RETURNS uuid LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := auth.uid();
BEGIN
  IF v_user IS NULL OR NOT EXISTS (
    SELECT 1 FROM auth.users u JOIN habilin_private.allowed_email_domain d
      ON d.domain = lower(split_part(u.email, '@', 2)) AND d.archived_at IS NULL
    WHERE u.id = v_user AND u.email_confirmed_at IS NOT NULL
      AND u.email IS NOT NULL AND u.deleted_at IS NULL
      AND EXISTS (SELECT 1 FROM auth.identities i WHERE i.user_id = u.id AND i.provider = 'google'
        AND lower(i.identity_data->>'email') = lower(u.email)
        AND i.identity_data->>'email_verified' = 'true')
  ) THEN RAISE EXCEPTION 'VSU_EMAIL_REQUIRED' USING ERRCODE = '42501'; END IF;
  RETURN v_user;
END $$;

CREATE OR REPLACE FUNCTION habilin_private.require_member(p_staff boolean DEFAULT false, p_admin boolean DEFAULT false)
RETURNS uuid LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := habilin_private.verified_user();
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM habilin_private.member m WHERE m.user_uuid = v_user
      AND m.archived_at IS NULL AND m.suspended_at IS NULL
      AND (NOT p_staff OR m.role IN ('moderator', 'administrator'))
      AND (NOT p_admin OR m.role = 'administrator')
  ) THEN RAISE EXCEPTION 'MEMBERSHIP_OR_ROLE_REQUIRED' USING ERRCODE = '42501'; END IF;
  RETURN v_user;
END $$;

CREATE OR REPLACE FUNCTION public.habilin_join(p_notice_version text, p_guidelines_version text)
RETURNS uuid LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := habilin_private.verified_user(); v_uuid uuid;
BEGIN
  IF EXISTS (SELECT 1 FROM habilin_private.member WHERE user_uuid = v_user
    AND (suspended_at IS NOT NULL OR archived_at IS NOT NULL)) THEN
    RAISE EXCEPTION 'ACCOUNT_INACTIVE_CONTACT_ADMIN' USING ERRCODE = '42501'; END IF;
  INSERT INTO habilin_private.member (user_uuid, privacy_notice_version, community_guidelines_version, created_by)
  VALUES (v_user, p_notice_version, p_guidelines_version, v_user)
  ON CONFLICT (user_uuid) DO UPDATE SET
    privacy_notice_version = EXCLUDED.privacy_notice_version,
    community_guidelines_version = EXCLUDED.community_guidelines_version,
    accepted_at = now(), updated_at = now()
  RETURNING uuid INTO v_uuid;
  RETURN v_uuid;
END $$;

-- Reader projection contains no bigint id, account/author UUID, or moderation fields.
CREATE OR REPLACE FUNCTION public.habilin_list_companies(p_search text DEFAULT '', p_limit integer DEFAULT 30, p_offset integer DEFAULT 0, p_city text DEFAULT NULL)
RETURNS TABLE (uuid uuid, name text, city text, description text, rating_count bigint, average_rating numeric)
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = '' AS $$
BEGIN
  PERFORM habilin_private.require_member();
  RETURN QUERY SELECT c.uuid, c.name, c.city, c.description,
    CASE WHEN count(DISTINCT e.created_by) >= 5 THEN count(*) ELSE NULL END,
    CASE WHEN count(DISTINCT e.created_by) >= 5 THEN round(avg(e.overall_rating), 1) ELSE NULL END
  FROM habilin_private.company c LEFT JOIN habilin_private.experience e
    ON e.company_uuid = c.uuid AND e.status = 'published' AND e.archived_at IS NULL
      AND EXISTS (SELECT 1 FROM habilin_private.member m JOIN auth.users u ON u.id = m.user_uuid
        JOIN habilin_private.allowed_email_domain d ON d.domain = lower(split_part(u.email, '@', 2)) AND d.archived_at IS NULL
        WHERE m.user_uuid = e.created_by AND m.archived_at IS NULL AND m.suspended_at IS NULL
          AND u.email_confirmed_at IS NOT NULL AND u.deleted_at IS NULL
          AND EXISTS (SELECT 1 FROM auth.identities i WHERE i.user_id = u.id AND i.provider = 'google'
            AND lower(i.identity_data->>'email') = lower(u.email) AND i.identity_data->>'email_verified' = 'true'))
  WHERE c.archived_at IS NULL AND c.name ILIKE '%' || left(coalesce(p_search, ''), 160) || '%'
    AND (p_city IS NULL OR c.city ILIKE '%' || left(p_city, 120) || '%')
  GROUP BY c.uuid, c.name, c.city, c.description
  ORDER BY c.name, c.uuid LIMIT greatest(1, least(coalesce(p_limit, 30), 100))
  OFFSET greatest(0, coalesce(p_offset, 0));
END $$;

CREATE OR REPLACE FUNCTION public.habilin_list_experiences(p_company_uuid uuid, p_limit integer DEFAULT 30, p_offset integer DEFAULT 0)
RETURNS TABLE (uuid uuid, company_uuid uuid, internship_year smallint, work_mode text,
  role_title text, title text, experience_text text, preparation_tips text, overall_rating smallint,
  is_anonymous boolean, author_display_name text, published_at timestamptz, updated_at timestamptz)
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = '' AS $$
BEGIN
  PERFORM habilin_private.require_member();
  RETURN QUERY SELECT e.uuid, e.company_uuid, e.internship_year, e.work_mode::text,
    e.role_title, e.title, e.experience_text, e.preparation_tips, e.overall_rating, e.is_anonymous,
    CASE WHEN e.is_anonymous THEN NULL ELSE e.author_display_name END, e.published_at, e.updated_at
  FROM habilin_private.experience e JOIN habilin_private.company c ON c.uuid = e.company_uuid
  WHERE e.company_uuid = p_company_uuid AND c.archived_at IS NULL
    AND e.status = 'published' AND e.archived_at IS NULL
  ORDER BY e.published_at DESC, e.uuid LIMIT greatest(1, least(coalesce(p_limit, 30), 100))
  OFFSET greatest(0, coalesce(p_offset, 0));
END $$;

CREATE OR REPLACE FUNCTION public.habilin_my_experiences()
RETURNS TABLE (uuid uuid, company_uuid uuid, internship_year smallint, work_mode text,
  role_title text, title text, experience_text text, preparation_tips text, overall_rating smallint,
  is_anonymous boolean, author_display_name text, status text, moderation_reason text,
  updated_at timestamptz, archived_at timestamptz)
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := habilin_private.require_member();
BEGIN
  RETURN QUERY SELECT e.uuid, e.company_uuid, e.internship_year, e.work_mode::text,
    e.role_title, e.title, e.experience_text, e.preparation_tips, e.overall_rating, e.is_anonymous,
    e.author_display_name, e.status::text, e.moderation_reason, e.updated_at, e.archived_at
  FROM habilin_private.experience e WHERE e.created_by = v_user
  ORDER BY e.updated_at DESC LIMIT 100;
END $$;

-- UUID is client-mintable. Clock/revision authority is server-side for moderation safety.
-- Explicit revision comparison rejects stale saves; this is not a generic LWW sync API.
CREATE OR REPLACE FUNCTION public.habilin_save_experience(
  p_uuid uuid, p_company_uuid uuid, p_internship_year smallint, p_work_mode text,
  p_role_title text, p_title text, p_experience_text text, p_preparation_tips text, p_overall_rating smallint,
  p_is_anonymous boolean, p_author_display_name text, p_submit boolean DEFAULT false,
  p_expected_updated_at timestamptz DEFAULT NULL)
RETURNS TABLE (uuid uuid, status text, updated_at timestamptz)
LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := habilin_private.require_member(); v_old habilin_private.experience%ROWTYPE;
  v_status habilin_private.experience_status;
BEGIN
  IF p_uuid IS NULL THEN RAISE EXCEPTION 'UUID_REQUIRED' USING ERRCODE = '22023'; END IF;
  IF NOT EXISTS (SELECT 1 FROM habilin_private.company c WHERE c.uuid = p_company_uuid AND c.archived_at IS NULL) THEN
    RAISE EXCEPTION 'COMPANY_NOT_AVAILABLE' USING ERRCODE = '23503'; END IF;
  SELECT e.* INTO v_old FROM habilin_private.experience e WHERE e.uuid = p_uuid FOR UPDATE;
  IF FOUND THEN
    IF v_old.created_by <> v_user OR v_old.archived_at IS NOT NULL THEN
      RAISE EXCEPTION 'EXPERIENCE_NOT_EDITABLE' USING ERRCODE = '42501'; END IF;
    IF p_expected_updated_at IS DISTINCT FROM v_old.updated_at THEN
      RAISE EXCEPTION 'STALE_REVISION' USING ERRCODE = '40001'; END IF;
    -- A new revision cannot inherit approval; editing a live post removes it from the feed.
    v_status := CASE WHEN p_submit OR v_old.status IN ('published', 'rejected') THEN 'pending'::habilin_private.experience_status
                     ELSE 'draft'::habilin_private.experience_status END;
    RETURN QUERY UPDATE habilin_private.experience e SET
      company_uuid = p_company_uuid, internship_year = p_internship_year,
      work_mode = p_work_mode::habilin_private.work_mode, role_title = p_role_title, title = p_title,
      experience_text = p_experience_text, preparation_tips = p_preparation_tips,
      overall_rating = p_overall_rating, is_anonymous = p_is_anonymous,
      author_display_name = CASE WHEN p_is_anonymous THEN NULL ELSE p_author_display_name END,
      status = v_status, submitted_at = CASE WHEN v_status = 'pending' THEN now() ELSE NULL END,
      published_at = NULL, reviewed_by = NULL, reviewed_at = NULL, moderation_reason = NULL,
      updated_at = greatest(clock_timestamp(), e.updated_at + interval '1 microsecond')
      WHERE e.uuid = p_uuid RETURNING e.uuid, e.status::text, e.updated_at;
  ELSE
    IF p_expected_updated_at IS NOT NULL THEN RAISE EXCEPTION 'STALE_REVISION' USING ERRCODE = '40001'; END IF;
    RETURN QUERY INSERT INTO habilin_private.experience AS e
      (uuid, company_uuid, internship_year, work_mode, role_title, title, experience_text, preparation_tips,
       overall_rating, is_anonymous, author_display_name, status, submitted_at, created_by)
    VALUES (p_uuid, p_company_uuid, p_internship_year, p_work_mode::habilin_private.work_mode,
      p_role_title, p_title, p_experience_text, p_preparation_tips, p_overall_rating, p_is_anonymous,
      CASE WHEN p_is_anonymous THEN NULL ELSE p_author_display_name END,
      CASE WHEN p_submit THEN 'pending'::habilin_private.experience_status ELSE 'draft'::habilin_private.experience_status END,
      CASE WHEN p_submit THEN now() ELSE NULL END, v_user)
    RETURNING e.uuid, e.status::text, e.updated_at;
  END IF;
END $$;

CREATE OR REPLACE FUNCTION public.habilin_archive_experience(p_uuid uuid)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := habilin_private.require_member();
BEGIN
  UPDATE habilin_private.experience SET archived_at = clock_timestamp(), updated_at = clock_timestamp()
  WHERE uuid = p_uuid AND created_by = v_user AND archived_at IS NULL;
  IF NOT FOUND THEN RAISE EXCEPTION 'EXPERIENCE_NOT_EDITABLE' USING ERRCODE = '42501'; END IF;
END $$;

CREATE OR REPLACE FUNCTION public.habilin_report(p_experience_uuid uuid, p_reason text, p_details text DEFAULT '')
RETURNS uuid LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := habilin_private.require_member(); v_uuid uuid;
BEGIN
  IF NOT EXISTS (SELECT 1 FROM habilin_private.experience e JOIN habilin_private.company c
    ON c.uuid = e.company_uuid AND c.archived_at IS NULL
    WHERE e.uuid = p_experience_uuid AND e.status = 'published' AND e.archived_at IS NULL) THEN
    RAISE EXCEPTION 'EXPERIENCE_NOT_AVAILABLE' USING ERRCODE = '22023'; END IF;
  INSERT INTO habilin_private.report (experience_uuid, reason, details, created_by)
    VALUES (p_experience_uuid, p_reason, p_details, v_user) RETURNING uuid INTO v_uuid;
  RETURN v_uuid;
END $$;

CREATE OR REPLACE FUNCTION public.habilin_staff_queue()
RETURNS TABLE (uuid uuid, company_uuid uuid, role_title text, title text, experience_text text,
  preparation_tips text, overall_rating smallint, is_anonymous boolean,
  author_display_name text, status text, updated_at timestamptz, open_reports bigint)
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = '' AS $$
BEGIN
  PERFORM habilin_private.require_member(true);
  RETURN QUERY SELECT e.uuid, e.company_uuid, e.role_title, e.title, e.experience_text, e.preparation_tips,
    e.overall_rating, e.is_anonymous, e.author_display_name, e.status::text, e.updated_at,
    (SELECT count(*) FROM habilin_private.report r WHERE r.experience_uuid = e.uuid AND r.status = 'open' AND r.archived_at IS NULL)
  FROM habilin_private.experience e WHERE e.archived_at IS NULL
    AND (e.status = 'pending' OR EXISTS (SELECT 1 FROM habilin_private.report r
      WHERE r.experience_uuid = e.uuid AND r.status = 'open' AND r.archived_at IS NULL))
  ORDER BY e.submitted_at NULLS LAST, e.uuid LIMIT 100;
END $$;

CREATE OR REPLACE FUNCTION public.habilin_staff_reports(p_experience_uuid uuid)
RETURNS TABLE (uuid uuid, experience_uuid uuid, reason text, details text, status text, created_at timestamptz)
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = '' AS $$
BEGIN
  PERFORM habilin_private.require_member(true);
  RETURN QUERY SELECT r.uuid, r.experience_uuid, r.reason, r.details, r.status::text, r.created_at
    FROM habilin_private.report r WHERE r.experience_uuid = p_experience_uuid AND r.archived_at IS NULL
    ORDER BY r.created_at LIMIT 100;
END $$;

CREATE OR REPLACE FUNCTION public.habilin_moderate(p_uuid uuid, p_status text, p_reason text,
  p_expected_updated_at timestamptz, p_guideline_hit boolean DEFAULT false)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := habilin_private.require_member(true); v_old habilin_private.experience%ROWTYPE;
BEGIN
  IF p_status NOT IN ('published', 'rejected', 'hidden') OR p_status IS NULL THEN
    RAISE EXCEPTION 'INVALID_REVIEW_STATUS' USING ERRCODE = '22023'; END IF;
  SELECT e.* INTO v_old FROM habilin_private.experience e WHERE e.uuid = p_uuid AND e.archived_at IS NULL FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'EXPERIENCE_NOT_AVAILABLE' USING ERRCODE = '22023'; END IF;
  IF v_old.created_by = v_user THEN RAISE EXCEPTION 'SELF_REVIEW_FORBIDDEN' USING ERRCODE = '42501'; END IF;
  IF p_expected_updated_at IS DISTINCT FROM v_old.updated_at THEN RAISE EXCEPTION 'STALE_REVISION' USING ERRCODE = '40001'; END IF;
  IF p_status = 'published' AND v_old.status <> 'pending' THEN
    RAISE EXCEPTION 'ONLY_PENDING_CAN_PUBLISH' USING ERRCODE = '22023'; END IF;
  IF coalesce(length(btrim(p_reason)), 0) = 0 THEN
    RAISE EXCEPTION 'MODERATION_REASON_REQUIRED' USING ERRCODE = '22023'; END IF;
  IF p_guideline_hit AND p_status NOT IN ('rejected', 'hidden') THEN
    RAISE EXCEPTION 'HIT_REQUIRES_GUIDELINE_ACTION' USING ERRCODE = '22023'; END IF;
  IF p_guideline_hit AND NOT v_old.guideline_hit_recorded THEN
    UPDATE habilin_private.member SET guideline_hits = guideline_hits + 1, updated_at = clock_timestamp()
      WHERE user_uuid = v_old.created_by;
  END IF;
  UPDATE habilin_private.experience SET status = p_status::habilin_private.experience_status,
    reviewed_by = v_user, reviewed_at = clock_timestamp(), moderation_reason = p_reason,
    guideline_hit_recorded = guideline_hit_recorded OR coalesce(p_guideline_hit, false),
    published_at = CASE WHEN p_status = 'published' THEN clock_timestamp() ELSE NULL END,
    updated_at = greatest(clock_timestamp(), updated_at + interval '1 microsecond') WHERE uuid = p_uuid;
END $$;

CREATE OR REPLACE FUNCTION public.habilin_resolve_report(p_uuid uuid, p_status text, p_note text)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := habilin_private.require_member(true); v_owner uuid;
BEGIN
  SELECT e.created_by INTO v_owner FROM habilin_private.report r
    JOIN habilin_private.experience e ON e.uuid = r.experience_uuid
    WHERE r.uuid = p_uuid AND r.status = 'open' AND r.archived_at IS NULL FOR UPDATE OF r;
  IF v_owner = v_user THEN RAISE EXCEPTION 'SELF_REVIEW_FORBIDDEN' USING ERRCODE = '42501'; END IF;
  IF p_status NOT IN ('resolved', 'dismissed') OR p_status IS NULL OR coalesce(length(btrim(p_note)), 0) = 0 THEN
    RAISE EXCEPTION 'REPORT_RESOLUTION_REQUIRED' USING ERRCODE = '22023'; END IF;
  UPDATE habilin_private.report SET status = p_status::habilin_private.report_status,
    resolution_note = p_note, resolved_by = v_user, resolved_at = clock_timestamp(), updated_at = clock_timestamp()
  WHERE uuid = p_uuid AND archived_at IS NULL AND status = 'open';
  IF NOT FOUND THEN RAISE EXCEPTION 'OPEN_REPORT_NOT_AVAILABLE' USING ERRCODE = '22023'; END IF;
END $$;

-- Administrator curates canonical companies. Contributors select one rather than create duplicates.
CREATE OR REPLACE FUNCTION public.habilin_save_company(p_uuid uuid, p_name text, p_city text, p_description text DEFAULT '', p_archive boolean DEFAULT false)
RETURNS uuid LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := habilin_private.require_member(false, true);
BEGIN
  IF p_uuid IS NULL THEN RAISE EXCEPTION 'UUID_REQUIRED' USING ERRCODE = '22023'; END IF;
  INSERT INTO habilin_private.company AS c (uuid, name, city, description, created_by, archived_at)
    VALUES (p_uuid, p_name, p_city, p_description, v_user, CASE WHEN p_archive THEN clock_timestamp() END)
  ON CONFLICT (uuid) DO UPDATE SET name = EXCLUDED.name, city = EXCLUDED.city,
    description = EXCLUDED.description, archived_at = EXCLUDED.archived_at, updated_at = clock_timestamp();
  RETURN p_uuid;
END $$;

-- Role/suspension authority is online-only; enrollment never accepts role from the client.
CREATE OR REPLACE FUNCTION public.habilin_set_member_access(p_member_uuid uuid, p_role text, p_suspended boolean)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := habilin_private.require_member(false, true); v_target habilin_private.member%ROWTYPE;
BEGIN
  SELECT m.* INTO v_target FROM habilin_private.member m WHERE m.uuid = p_member_uuid AND m.archived_at IS NULL FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'MEMBER_NOT_AVAILABLE' USING ERRCODE = '22023'; END IF;
  IF v_target.user_uuid = v_user THEN RAISE EXCEPTION 'SELF_ACCESS_CHANGE_FORBIDDEN' USING ERRCODE = '42501'; END IF;
  UPDATE habilin_private.member SET role = p_role::habilin_private.member_role,
    suspended_at = CASE WHEN p_suspended THEN clock_timestamp() ELSE NULL END, updated_at = clock_timestamp()
    WHERE uuid = p_member_uuid;
END $$;

-- Minimal account closure: immediate hiding; Auth deletion and retention purge are operational tasks.
CREATE OR REPLACE FUNCTION public.habilin_close_membership()
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_user uuid := habilin_private.require_member();
BEGIN
  UPDATE habilin_private.experience SET archived_at = clock_timestamp(), updated_at = clock_timestamp()
    WHERE created_by = v_user AND archived_at IS NULL;
  UPDATE habilin_private.report SET archived_at = clock_timestamp(), updated_at = clock_timestamp()
    WHERE created_by = v_user AND archived_at IS NULL;
  UPDATE habilin_private.member SET archived_at = clock_timestamp(), updated_at = clock_timestamp()
    WHERE user_uuid = v_user;
END $$;

-- Only this project's functions are changed. Do not revoke unrelated public functions.
DO $$ DECLARE f record; BEGIN
  FOR f IN SELECT p.oid::regprocedure AS signature, n.nspname AS schema_name
    FROM pg_proc p JOIN pg_namespace n ON n.oid = p.pronamespace
    WHERE n.nspname = 'habilin_private' OR (n.nspname = 'public' AND p.proname LIKE 'habilin\_%' ESCAPE '\')
  LOOP
    EXECUTE format('REVOKE ALL ON FUNCTION %s FROM PUBLIC, anon, authenticated', f.signature);
    IF f.schema_name = 'public' THEN
      EXECUTE format('GRANT EXECUTE ON FUNCTION %s TO authenticated', f.signature);
    END IF;
  END LOOP;
END $$;

COMMENT ON SCHEMA habilin_private IS 'Private ownership and moderation data; never expose through Data API or sync payloads.';
COMMENT ON TABLE habilin_private.experience IS 'One live experience/rating per company and author. Reader RPC excludes author identifiers and server bigint id.';
COMMENT ON TABLE habilin_private.member IS 'Domain-account membership; verified VSU email proves domain access only, not enrollment or program.';
COMMIT;
