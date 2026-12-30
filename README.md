# nick.drzayich.com

Private family archive (videos, audio, pictures) for Nick only.
Completely separate from drzayich.com: separate repo, separate Supabase
project, separate login, separate content. Do not reuse the
drzayich.com Supabase project or its users.

## How it works

- Static site on GitHub Pages (this repo), custom domain
  `nick.drzayich.com` via the `CNAME` file.
- Real sign-in via Supabase Auth (new, separate project). Until
  `config.js` is filled in, the site shows a setup notice and hides
  the archive. There is no client-side password gate.
- Archive items live in the Supabase `media_items` table; uploaded
  files live in the private `archive-media` Storage bucket and are
  served through short-lived signed URLs after sign-in.
- Row Level Security restricts everything to one email
  (`ALLOWED_EMAIL` in `config.js`).

## One-time setup

1. **GitHub:** create public repo `nickdrzayich/nick.drzayich.com`,
   push these files to `main`. Settings → Pages → Deploy from branch
   `main` / root. Custom domain: `nick.drzayich.com`. Enable
   **Enforce HTTPS** once the certificate is issued.
   - The repo is public (GitHub Pages), so never commit private media,
     passwords, or the Supabase `service_role` key. The anon key in
     `config.js` is OK only because RLS locks data to Nick's login.
2. **DNS (Bluehost):** add exactly one record and touch nothing else:
   - Type: `CNAME`, Host: `nick`, Points to: `nickdrzayich.github.io`,
     TTL: 1 hour.
   - Do not change `@`, `www`, MX, or TXT records — drzayich.com and
     email depend on them.
3. **Supabase:** create a NEW free project (separate from
   drzayich.com's). SQL editor → run `supabase-setup.sql`.
   Authentication → Users → add Nick's one login; disable public
   sign-ups if the plan allows. Project Settings → API → copy the
   Project URL and anon public key into `config.js`, commit, push.

## Adding media

- **YouTube:** sign in → “Add media” → YouTube → paste the link/ID.
  Note: embeds still follow YouTube's rules; anything YouTube flagged
  stays flagged there. The hard-drive original is the safe copy.
- **Hard drive:** sign in → “Add media” → choose Video/Audio/Picture →
  pick the file. It uploads to the private bucket. Large videos may
  hit Supabase free-tier file-size/storage limits — check the project
  limits before bulk-uploading; a paid tier or different storage is a
  separate decision for Nick.
- `media.json` is only for public-safe entries (it is in a public
  repo). `media.sample.json` shows the entry shape. Private items
  belong in Supabase, not in `media.json`.
