VELA Management System - Version 2.4
====================================

All features from V2.3 are retained. This copy adds:
- Main-menu module: Technical & Financial Offers.
- Editable offer identity, customer/project details, price, currency, amount in words, notes, and warranty terms.
- Add/remove technical sections and edit each section's bullet list.
- Editable payment schedule with live installment amounts and percentage total.
- Save multiple offers locally, reopen/edit them, or delete them.
- Export a saved or in-progress offer to a branded, print-ready A4 PDF using the VELA logo and colors. Choose "Save as PDF" in the print dialog.
- Starter content is based on the supplied VELA technical and financial offer and can be fully adapted per client.

Run on Windows:
1. Extract the folder completely.
2. Double-click START_VELA.bat, or open index.html in Chrome/Edge.

Cloud deployment (Vercel + Supabase)
====================================

The deployed app uses Supabase Auth and the Supabase Postgres database. Vercel serves the static app and its /api/config endpoint. Do not put a Supabase service_role key in the browser or in Vercel environment variables for this app.

1. In Supabase, open SQL Editor and run supabase/schema.sql.
2. In Supabase Authentication > Users, create the first user. Turn off public sign-ups in Authentication settings so only users you create can access the shared company data. Additional authorized users can be created from the Users page.
3. In Vercel, open the project linked to this GitHub repository. Add these Project Environment Variables for Production (and Preview if needed):
   SUPABASE_URL = the Project URL from Supabase Project Settings > API
   SUPABASE_ANON_KEY = the publishable/anon key from Supabase Project Settings > API Keys
4. Redeploy the Vercel project after adding the variables. Vercel deploys the site and /api/config function from this repository.
5. Open the Vercel URL and sign in with the Supabase user you created. The app data is shared by all authenticated users.

Moving existing browser data
============================

Before using the cloud version, save a backup from Settings > Backup & Restore in the old local app. If Settings is no longer accessible, open index.html from the same folder and browser profile where the local app was used, click “Download old browser data” on the login screen, then sign in to the deployed app and use Settings > Import Backup. The import is written to Supabase and becomes the shared cloud data. The separate recover-local-data.html page is also available as a recovery option.

Every change is saved in the browser and synced to Supabase. If another session saves at the same time, the app stops overwriting cloud data and asks you to sign out and back in to load the newest copy. Continue to use regular backups from Settings.

For a production business system, use a Supabase plan with automatic backups and a Vercel plan permitted for commercial use. Supabase's free projects can pause after inactivity and do not include automatic backups.
