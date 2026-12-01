# ZOZO PACK (`zozopack.com`) — Production Deployment Package

## Included Files
- `index.html` — Complete responsive Landing Page + 3D Scratch Card Customizer + WhatsApp & Supabase Cloud Sync
- `api/orders.js` — Vercel Serverless Function uploading customer Brand Logos & Print Proofs to Supabase Storage (`brand-logos`) and saving orders in `public.zozo_orders`
- `api/cashfree-order.js` — Pre-wired Cashfree Sandbox/Production Order creation API for Phase 2 online payments
- `supabase_setup.sql` — 1-click SQL script to create `zozo_orders` table & `brand-logos` public storage bucket
- `vercel.json` & `package.json` — Zero-config Vercel deployment config

## Quick Launch Steps
1. Upload all files in this folder (`index.html`, `api/`, `vercel.json`, `package.json`, `supabase_setup.sql`) to a GitHub repository (e.g. `zozopack-web`).
2. In Supabase Dashboard -> **SQL Editor**, paste `supabase_setup.sql` and click **Run**.
3. In Vercel -> **Add New Project**, import your `zozopack-web` GitHub repo, connect the **Supabase Integration** (or add `SUPABASE_URL` & `SUPABASE_SERVICE_ROLE_KEY` in Environment Variables), and click **Deploy**.
4. In Vercel -> **Settings -> Domains**, add `zozopack.com` and `www.zozopack.com`, then copy the shown `A` and `CNAME` records into Hostinger -> **Domains -> zozopack.com -> DNS / Nameservers**.
