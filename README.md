# BRILZO — runnable website starter

This ZIP contains the BRILZO Next.js website project, all four academic divisions, the supplied original crest, the supplied payment QR image, the seven supplied team photographs, the original legacy HTML reference, and a Supabase database migration.

**What is runnable now:** the responsive public website/landing page. It can run locally without Supabase credentials.

**What is not yet a live feature:** student authentication, student/faculty/admin dashboards, course checkout, payment verification, gated lessons, question practice/test engine, analytics and CMS. The included SQL is a starting database foundation, not a complete deployed LMS. Do not accept payments or promise course access based on this starter alone.

## 1. Run the website on your computer

1. Install Node.js 20.9 or newer (the LTS release is recommended).
2. Extract this ZIP to a folder, for example `BRILZO`.
3. Open Terminal / Command Prompt inside that folder.
4. Run:

```bash
npm install
npm run dev
```

5. Open `http://localhost:3000` in your browser.

To create and run a production build locally:

```bash
npm run typecheck
npm run build
npm run start
```

## 2. Connect a fresh Supabase project (database foundation only)

1. Create a project at https://supabase.com/.
2. In the Supabase dashboard, open **SQL Editor**.
3. Copy and run `supabase/migrations/0001_initial_platform.sql`.
4. In **Authentication → Providers**, configure Email OTP and your email sender/SMTP settings.
5. Copy `.env.example` to `.env.local` and set `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` from **Project Settings → API**.
6. Restart the development server after changing environment variables.

The current landing page does not yet call Supabase; these steps prepare the database for the next development phase. Never put the service-role key in browser code or a `NEXT_PUBLIC_` variable. The initial migration intentionally does not allow students to self-assign staff roles.

To make an initial administrator after that person has registered, run this in the SQL Editor, replacing the email with the administrator's registered email:

```sql
insert into public.user_roles(user_id, role)
select id, 'admin'::public.app_role
from auth.users
where email = 'ADMIN_EMAIL_HERE'
on conflict do nothing;
```

## 3. Deploy the public website

A straightforward option is Vercel:

1. Create a Git repository and push this project.
2. Import that repository into https://vercel.com/.
3. Set the framework preset to Next.js (normally detected automatically).
4. Add environment variables only if you later enable Supabase features.
5. Deploy and test the generated domain.

Supabase is the database/authentication service; it does not host this Next.js website. A hosting account (such as Vercel) is needed for a public website. Domain purchase/DNS, email sender configuration and payment gateway onboarding are separate account-level steps.

## 4. Important safety and launch checklist

- The QR displayed on the site is the image supplied by the owner. Verify its payee name and destination independently before publishing or accepting payment.
- The payment QR is display-only. There is no payment verification or automatic course unlock in this build.
- Never activate an enrollment from a user-entered UTR alone. Implement server-side order creation, gateway signature validation, webhook verification and idempotent enrollment activation first.
- Add enrollment checks to every paid lesson, file, video and question endpoint before uploading paid content.
- Build and test student, faculty and admin screens; role-scoped permissions; content authoring; assessment/grading; backups; monitoring; privacy/terms/refund policies; and security/accessibility reviews.
- Verify team profile wording and obtain permission from each person before commercial publication.
- Do not describe sample or unverified questions as PYQs. Record exam, year, paper/shift and source for every PYQ.

## 5. Project map

- `app/` — Next.js page, layout and styles.
- `lib/divisions.ts` — four divisions and the exam names currently listed.
- `public/assets/crest-brilzo.jpg` — supplied original crest.
- `public/assets/payment-qr.jpg` — supplied original QR image (display-only).
- `public/assets/team/` — seven supplied team photographs.
- `public/legacy-starter.html` — supplied legacy website retained as a reference.
- `supabase/migrations/0001_initial_platform.sql` — database foundation.
- `LEGACY-SETUP-REFERENCE.md`, `LEGACY-schema-reference.sql` — legacy setup/schema references.
- `BUILD-STATUS.md` — current scope and outstanding work.
