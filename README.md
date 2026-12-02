# URBAN TECH AND REPAIR — Price Calculator (standalone deploy package)

Your own full website — **not a Muse link**. Free to run: Supabase (free plan) + Vercel (free plan) + GitHub (free). **$0 / month.**

## What is in this folder

| File | What it is |
|---|---|
| `index.html` | The whole calculator — Laptop / Desktop / Monitor tabs, all prices, sequential discounts, 7.5% tax, big blue price-before-tax, biggest green price-after-tax, sticky bar, light/dark toggle, missing-basics warning, Admin panel. If Supabase is not set up yet, it still works with the built-in prices. |
| `config.js` | **You fill this in** — your Supabase URL and anon key (step 1 of DEPLOY.md). |
| `supabase-schema.sql` | Creates the 3 Supabase tables and seeds them with the exact prices: **131 price options, 8 discounts, admin password 32246**. Run it once in Supabase SQL Editor. |
| `vercel.json` | Vercel settings. No change needed. |
| `DEPLOY.md` | Step-by-step instructions — follow it yourself on your laptop. |
| `logo.png` | *Optional — not included.* If you have the URBAN TECH AND REPAIR logo PNG, put it here as `logo.png` and it shows in the header. Without it, the header shows “URBAN TECH & REPAIR” in text. |

## What still needs YOU (Muse cannot do this for you)

1. Create a **free Supabase** account/project, run `supabase-schema.sql`, copy the URL + anon key into `config.js`.
2. Create a **free GitHub** account/repo, upload this folder.
3. Create a **free Vercel** account/project from that GitHub repo and deploy. Vercel gives you your own link, e.g. `urban-tech-and-repair.vercel.app`.

Full steps: see **DEPLOY.md**.

## How Admin works

- Click **Admin** on the site, enter password **32246** (the starting password).
- Edit any price, add a new option, delete an option, edit discounts — press **Save all changes**. It saves to Supabase and **appears to everyone instantly**.
- Change the password: in Admin, under “Change admin password”, enter the current password and a new one. The new password works for all admins from then on.

## Important — read this

- **32246 is your zip code, not a secret.** Anyone who knows it can open Admin. This is fine for internal store use, as you said — just do not treat it as secure, and change it in Admin if you want.
- The Supabase **anon key is public by design** — it is in `config.js` and anyone who opens the site can see it. That is normal for this setup. Do **not** put customer data, payments, or anything private in these tables. Prices only.
- The calculator itself is **free** on the free plans. If the store grows very big (thousands of price checks a day), Supabase/Vercel may ask you to upgrade — for a small store this will not happen.

## If something goes wrong

- Site opens but prices look wrong / Admin edits do not appear for others: Supabase is probably not connected. Check `config.js` — the URL must be `https://YOUR-PROJECT.supabase.co` (your real project, not the placeholder) and the anon key must be the **anon / public** key, not the service key.
- Site shows “Not connected to Supabase yet”: same as above — it is running on built-in prices until you fill in `config.js` and redeploy.
- After changing prices in Supabase directly: just reload the site.
