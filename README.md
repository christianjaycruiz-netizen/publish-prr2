# BSLPI — Student Productivity Hub

BSLPI is a responsive student dashboard for organizing notes, tasks, reminders, calendar events, study sessions, and weekly goals. It supports local use and optional Supabase cloud synchronization with Google authentication.

## Features

- Dashboard with upcoming tasks, notes, reminders, goals, calendar events, and progress
- Notes with categories and file attachments
- Tasks, categories, archives, and recycle bin
- Calendar and scheduled event management
- Daily thought and study/focus timer
- Weekly goals and progress tracking
- Light and dark themes with selectable accent colors
- Responsive desktop and mobile navigation
- Google sign-in and per-user cloud workspace storage
- Scheduled email reminders through Supabase Edge Functions, `pg_cron`, and Resend

## Technology

- HTML, CSS, and vanilla JavaScript
- Supabase Authentication, PostgreSQL, Row Level Security, Vault, and Edge Functions
- Resend for reminder email delivery
- Static hosting (compatible with Netlify, GitHub Pages, or another static host)

## Project Structure

```text
.
├── index.html                 # Main application page
├── assets/images/             # Icons and images
├── styles/                    # Desktop, mobile, calendar, and theme styles
├── scripts/
│   ├── script.js              # Application behavior and local/cloud state
│   ├── supabase-auth.js       # Supabase authentication
│   ├── supabase-config.js     # Public browser Supabase configuration
│   └── mobile.js              # Mobile navigation behavior
├── supabase/
│   ├── migrations/            # Workspace and reminder database migrations
│   ├── functions/             # Reminder Edge Function
│   ├── schedule-reminders.sql # Cron scheduling SQL
│   └── config.toml
└── docs/                      # Detailed setup documentation
```

## Run Locally

Serve the project over HTTP instead of opening `index.html` directly. OAuth redirects require an HTTP origin.

Using Python:

```bash
python3 -m http.server 4173
```

Then open:

```text
http://localhost:4173
```

You can also use the VS Code Live Server extension.

## Supabase Setup

1. Create a Supabase project.
2. Run `supabase/migrations/supabase-setup.sql` in the Supabase SQL Editor.
3. Enable Google authentication in Supabase.
4. Add the local and deployed site URLs to Supabase Authentication redirect URLs.
5. Update `scripts/supabase-config.js` with the public Supabase project URL and publishable/anon key.

The publishable key is safe to use in browser code. Never place a Supabase service-role/secret key in HTML, JavaScript, or Netlify public environment variables.

Detailed instructions are available in [docs/README-SETUP.md](docs/README-SETUP.md).

## Email Reminders

Email reminders require additional Supabase configuration:

1. Run `supabase/migrations/20261209000000_email_reminders.sql`.
2. Verify a sending domain and create an API key in Resend.
3. Deploy `supabase/functions/process-reminders` with the Supabase CLI.
4. Set the Edge Function secrets for Resend and the reminder cron secret.
5. Add the project URL and cron secret to Supabase Vault.
6. Run `supabase/schedule-reminders.sql` to enable the once-per-minute job.

See [docs/README-SETUP.md](docs/README-SETUP.md) for the complete setup and testing steps.

## Development Notes

- Application state is stored per authenticated Supabase user when cloud sync is available.
- Note attachments are currently stored as base64 data URLs in workspace JSON.
- The custom background image is also currently stored in workspace JSON.
- For larger deployments, attachments should move to Supabase Storage with private per-user storage policies.

## Security

- Row Level Security protects the workspace and reminder tables.
- Authentication must be enabled for protected database operations.
- Provider secrets belong only in Supabase Vault or Edge Function secrets.
- Browser code should contain only public Supabase configuration.

## License

No license has been specified for this project.
