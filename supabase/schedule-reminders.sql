
-- Remove the existing reminder schedule
SELECT cron.unschedule(jobid)
FROM cron.job
WHERE jobname = 'bslpi-process-reminders';

-- Create the corrected schedule
SELECT cron.schedule(
  'bslpi-process-reminders',
  '* * * * *',
  $job$
    SELECT net.http_post(
      url := (
        SELECT decrypted_secret
        FROM vault.decrypted_secrets
        WHERE name = 'SUPABASE_URL'
      ) || '/functions/v1/process-reminders',
      headers := jsonb_build_object(
        'Content-Type', 'application/json',
        'x-reminder-cron-secret', (
          SELECT decrypted_secret
          FROM vault.decrypted_secrets
          WHERE name = 'REMINDER_CRON_SECRET'
        )
      ),
      body := '{}'::jsonb,
      timeout_milliseconds := 55000
    );
  $job$
);
