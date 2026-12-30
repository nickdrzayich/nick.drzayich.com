// nick.drzayich.com — Supabase configuration
//
// Fill these in from the NEW, separate Supabase project for this site
// (Supabase dashboard → Project Settings → API).
//
// The anon/public key is safe to publish ONLY because Row Level Security
// (see supabase-setup.sql) restricts every table/bucket to the one
// allowed login email below. NEVER put the service_role key in this repo.
//
// Until both values are filled in, the site shows a setup notice and
// does NOT display the archive. There is intentionally no client-side
// password gate: that would not be real protection.
window.ARCHIVE_CONFIG = {
  SUPABASE_URL: "https://tfocfgisbyyfpclsvtjh.supabase.co",
  SUPABASE_ANON_KEY: "sb_publishable_CuTsdWi8yu8xln6QCRrpvQ_pItbTo1z",
  ALLOWED_EMAIL: "nickdrzayich@gmail.com",
  STORAGE_BUCKET: "archive-media"
};
