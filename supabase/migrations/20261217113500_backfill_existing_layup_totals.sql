UPDATE public.training_sessions
SET layup_shots_attempted = shots_attempted,
    layup_shots_made = shots_made,
    shots_attempted = 0,
    shots_made = 0
WHERE focus_area = 'layup'
  AND layup_shots_attempted = 0
  AND layup_shots_made = 0
  AND shots_attempted > 0;
