CREATE TABLE IF NOT EXISTS public.training_goals (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  week_start date NOT NULL,
  target_attempts integer NOT NULL DEFAULT 300 CHECK (target_attempts > 0 AND target_attempts <= 10000),
  target_pct numeric(5,2) NOT NULL DEFAULT 45 CHECK (target_pct >= 0 AND target_pct <= 100),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT training_goals_user_week_unique UNIQUE (user_id, week_start)
);
ALTER TABLE public.training_goals ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS training_goals_owner_all ON public.training_goals;
CREATE POLICY training_goals_owner_all ON public.training_goals FOR ALL TO authenticated USING ((SELECT auth.uid()) = user_id) WITH CHECK ((SELECT auth.uid()) = user_id);
REVOKE ALL ON public.training_goals FROM anon, PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.training_goals TO authenticated;
CREATE INDEX IF NOT EXISTS training_goals_user_week_idx ON public.training_goals (user_id, week_start DESC);
