# Student Fee Manager — Setup Guide

A lightweight, responsive student register and fee collection app. It uses Supabase PostgreSQL for cloud storage and XLSX export for Excel reports.

## 1. Create the cloud database


PrasannaHari@22$%

1. Open https://supabase.com and create a project.
2. Choose a strong database password and a region close to your users (for example, Mumbai if available).
3. Wait for the project to finish provisioning.
4. Open **SQL Editor** in the Supabase dashboard.
5. Open `schema.sql` from this project, copy all its contents, paste into SQL Editor, and click **Run**.

## 2. Create the single admin login

1. In Supabase, open **Authentication → Users**.
2. Choose **Add user / Create new user**.
3. Enter the admin email and a strong password. Confirm the user if the dashboard asks.
4. Open **Authentication → Settings** and disable public sign-ups (wording may be “Allow new users to sign up”). This prevents visitors from creating accounts.
5. Keep the admin credentials private.

The SQL policies allow authenticated users to manage records. Disabling public sign-ups and keeping the admin login private is important for this single-admin starter setup.

## 3. Connect the app to Supabase

1. In Supabase, open **Project Settings → API** (or **API Keys**).
2. Copy the Project URL.
3. Copy the publishable key (or legacy `anon` key). Do **not** use the `service_role` or secret key in the browser.
4. Open `config.js` and replace the two placeholder values:

```js
const SUPABASE_URL = 'https://YOUR-PROJECT-REF.supabase.co';
const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY';
```

Save the file.

## 4. Run locally for a quick test

You need a static web server (do not open `index.html` as a `file://` URL). From this folder run:

```bash
python -m http.server 8080
```

Then visit `http://localhost:8080` in your browser and sign in with the admin user created in step 2.

## 5. Publish online using Vercel

1. Create a GitHub repository and upload the contents of this folder (`index.html`, `config.js`, `schema.sql`, and this guide).
2. In Vercel, choose **Add New → Project**, import the repository.
3. Framework preset: **Other**. Build command: leave empty. Output directory: `.` (or leave default if Vercel detects static files).
4. Deploy. Vercel will provide a public HTTPS URL.
5. Open that URL and sign in.

Because this is a static app, `config.js` is served to visitors. The Supabase publishable/anon key is designed to be public; security is enforced by Supabase Authentication and Row Level Security. Never put a database password or `service_role` key in `config.js`.

## What is included

- Student serial number, name, course/class, joining date, course fee and class status.
- Multiple payment entries per student, including date, amount, method, reference and notes.
- Payment history per student.
- Automatic paid amount, balance and payment status (Pending, Partial, Fully Paid).
- Dashboard totals and search/filter controls.
- Excel workbook export with two sheets: Student Register and Payment History.

## Important notes / current scope

- Payment status is calculated from actual payment entries; do not manually edit it.
- The app prevents negative payment amounts but does not block overpayments. Any overpayment is shown as zero balance; review payment entries carefully.
- This starter is intended for one trusted admin login. For multiple staff with different permissions, add role-based policies before enabling additional accounts.
- Keep regular backups using Supabase's database backup options.
