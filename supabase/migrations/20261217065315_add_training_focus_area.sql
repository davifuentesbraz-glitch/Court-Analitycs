ALTER TABLE public.training_sessions ADD COLUMN IF NOT EXISTS focus_area text;
ALTER TABLE public.training_sessions DROP CONSTRAINT IF EXISTS training_sessions_focus_area_check;
ALTER TABLE public.training_sessions ADD CONSTRAINT training_sessions_focus_area_check CHECK (focus_area IS NULL OR focus_area = ANY (ARRAY['mixed','layup','midrange','three_point','free_throw']::text[]));
