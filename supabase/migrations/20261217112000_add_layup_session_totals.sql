ALTER TABLE public.training_sessions
  ADD COLUMN IF NOT EXISTS layup_shots_attempted integer NOT NULL DEFAULT 0 CHECK (layup_shots_attempted >= 0),
  ADD COLUMN IF NOT EXISTS layup_shots_made integer NOT NULL DEFAULT 0 CHECK (layup_shots_made >= 0 AND layup_shots_made <= layup_shots_attempted);
