# DEPLOY.md — Publish your own website (free, $0)

**Do this on your laptop, in Chrome. About 20–30 minutes the first time.**
Muse cannot create these accounts for you — you sign in yourself with your own email.

---

## STEP 1 — Supabase (free database) — 10 minutes

1. Go to **https://supabase.com** → click **Start your project** → sign up with Google (use your Gmail) or email.
2. Click **New project**.
   - Name: `urban-tech-calculator`
   - Database password: pick a strong password and **write it down** (you need it only for Supabase, not for the calculator).
   - Region: choose the closest one (US East is fine for Jacksonville).
   - Click **Create new project** and wait 1–2 minutes.
3. In the left menu click **SQL Editor** → **New query**.
4. Open the file **`supabase-schema.sql`** from this folder, select all (Ctrl+A), copy (Ctrl+C), paste it into the SQL Editor, and click **Run**.
   - You should see “Success. No rows returned.”
   - Check: run `select count(*) from public.price_options;` — it should say **131**.
5. In the left menu click **Project Settings** (gear icon) → **API**.
   - Copy **Project URL** — it looks like `https://abcdefg.supabase.co`
   - Copy **anon public** key (the long one labelled `anon` / `public` — **NOT** the `service_role` key).
6. Open **`config.js`** from this folder in Notepad and replace the two placeholders:
   ```js
   SUPABASE_URL: "https://abcdefg.supabase.co",
   SUPABASE_ANON_KEY: "eyJhbGciOi... (your long anon key)",
   ```
   Save the file.

**خطوة ١ بالعربي باختصار:** اعمل حساب مجاني على supabase.com، اعمل مشروع جديد، روح على SQL Editor والصق ملف `supabase-schema.sql` وشغّلو، بعدين انسخ الـ URL والـ anon key وحطن بملف `config.js`.

---

## STEP 2 — GitHub (free) — 5 minutes

1. Go to **https://github.com** → sign up / sign in.
2. Click **+** (top right) → **New repository**.
   - Name: `urban-tech-calculator`
   - Choose **Public**
   - Click **Create repository**.
3. On the new repo page click **uploading an existing file**.
4. Drag **all the files from this folder** into the upload box: `index.html`, `config.js`, `vercel.json`, `supabase-schema.sql`, `README.md`, `DEPLOY.md` (and `logo.png` if you have it).
   - **Important:** upload `config.js` **after** you filled in your Supabase URL and key in Step 1.
5. Click **Commit changes**.

**خطوة ٢ بالعربي:** اعمل حساب على github.com، اعمل مستودع جديد باسم `urban-tech-calculator`، وارفع كل ملفات هالمجلد.

---

## STEP 3 — Vercel (free hosting) — 5 minutes

1. Go to **https://vercel.com** → **Sign up** → choose **Continue with GitHub** and allow Vercel to see your GitHub.
2. Click **Add New… → Project**.
3. Find `urban-tech-calculator` in the list and click **Import**.
4. Leave everything as it is (Framework Preset: **Other**) and click **Deploy**.
5. Wait about 1 minute. Vercel gives you a link like:
   **`https://urban-tech-calculator.vercel.app`**
   That is your own website — not a Muse link.

**خطوة ٣ بالعربي:** اعمل حساب على vercel.com عن طريق GitHub، اختار مشروع `urban-tech-calculator`، واضغط Deploy — بيطلعلك رابط موقعك الخاص.

---

## STEP 4 — Test it

1. Open your new Vercel link on your phone and on the store computer.
2. Pick a laptop: 15" ($50) + i5 ($40) + 10th Gen ($80) + 16GB DDR4 ($50) + 512GB SSD ($60) = **$280 before tax, $301.00 after tax**. If you see that, the prices loaded correctly.
3. Click **Admin**, enter **32246**, change one price (e.g. 15" from $50 to $51), press **Save all changes**, then reload the site on another phone/computer — the new price should be there. **Change it back to $50 afterwards.**
4. In Admin, under “Change admin password”, you can change 32246 to a new password whenever you want.

---

## After that — every day use

- **Staff / customers:** open your Vercel link (or its QR code) and use the calculator normally. Nothing to install.
- **Change a price:** Admin → 32246 → edit → Save all changes. Everyone sees it instantly. No re-deploy needed.
- **Change a price later and it does not show?** Reload the page. If it still does not show, check that `config.js` on GitHub has the right Supabase URL/key, and that the SQL in Step 1 ran without errors.

## If you get stuck

- “Success. No rows returned” did not appear in Step 1: the SQL did not run — check you pasted the **whole** `supabase-schema.sql` file.
- Vercel shows a 404: the repo probably does not contain `index.html` at the top level (not inside a subfolder). Re-upload the files to the top of the repo.
- Admin login says “Wrong admin password”: the starting password is **32246**. If you changed it in Admin and forgot it, run this in Supabase SQL Editor: `update public.settings set value='32246' where key='admin_password';`
