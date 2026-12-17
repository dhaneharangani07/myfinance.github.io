# Money Tracker

Pay-cycle money tracker. Frontend on GitHub Pages, data in Supabase.

## Supabase setup (once)
1. supabase.com -> New project
2. SQL Editor -> run `supabase-setup.sql`
3. Project Settings -> API: copy the **Project URL** and **anon public** key
4. In `index.html`, find `var SUPABASE={url:'',anonKey:''}` near the end and paste both values
5. First visit auto-loads the starting data into Supabase if the table is empty

## GitHub Pages
1. Upload `index.html` (and these files) to the repo root
2. Settings -> Pages -> Deploy from a branch -> `main` / root
3. Open https://<username>.github.io/<repo>/

## Storage order
Claude artifact DB -> Supabase (if configured) -> browser localStorage.
Export CSV from the Log tab any time as a backup.

Note: the anon key is visible in the page source. With the quick-start policy,
anyone who has the key can read/write the data - keep the URL to yourself,
or add Supabase Auth + a stricter policy later.
