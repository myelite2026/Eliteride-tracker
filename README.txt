ELITERIDE BUSINESS TRACKER – IPAD APP WITH CLOUD SYNC

INSTALL / HOST
This is an installable Progressive Web App (PWA). It must be hosted at an HTTPS address before iPad installation.

1. Create a free GitHub account (if needed) and a new public repository named eliteride-tracker.
2. Upload all files in this package to the repository root: index.html, manifest.json, sw.js, icon-192.png, icon-512.png. The SQL file and this README are setup instructions and do not need to be hosted.
3. In GitHub repository Settings > Pages, choose Deploy from a branch, select main and /(root), then Save.
4. Wait for GitHub Pages to provide the HTTPS site address.
5. On iPad, open that address in Safari, tap Share > Add to Home Screen > Add.

ONE-TIME CLOUD SETUP (Supabase)
Cloud synchronization uses Supabase. You create the cloud project and an account; no cloud credentials are embedded in this package.

1. Go to https://supabase.com and create a free project. Choose a strong database password and keep it safe.
2. In the Supabase project, open SQL Editor > New query. Paste the contents of supabase-setup.sql and run it.
3. In Project Settings > API (or Connect), copy the Project URL and the publishable/anon key. NEVER use or share the service_role/secret key.
4. Open your hosted EliteRide app. In the Cloud sync section, paste the Project URL and publishable/anon key, then tap Connect cloud project.
5. Enter your email and a password of at least 8 characters. Tap Create account. If Supabase email confirmation is enabled, confirm from your email, return to the app and Sign in.
6. On your other iOS device, open the same hosted app, enter the same project URL/key, and sign in with the same EliteRide account.

HOW SYNC WORKS
- Transactions are stored locally first, so you can keep entering data while offline.
- When online, changes are uploaded automatically after a short pause; use Sync now to force a sync.
- Signed-in devices receive updates from another device while the app is open and connected.
- The first sign-in downloads the cloud record set if one exists. If the cloud is empty, the device's local transactions are uploaded.
- This initial version stores the full transaction list as one account document. Avoid editing the same records on two devices at exactly the same time; the most recent full-list update can replace another device's recent edits. Export periodic JSON backups regardless.

DATA / PRIVACY
- Supabase authentication protects each account. Row-level security policies in the SQL file restrict each account to its own data.
- Transaction data and receipt photos are stored in the user's Supabase row as JSON. Very large receipt images may exceed practical database row limits; use modest receipt photos.
- Local records remain on each device after sign-out. Do not share your login. Keep regular JSON backups and retain original receipts for tax records.
- Supabase free-plan quotas and terms can change; check the current Supabase plan details.
- This is a bookkeeping aid, not tax or accounting advice.
