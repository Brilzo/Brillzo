# BRILZO — Complete website starter

## Files
- `index.html` — responsive single-page website with Home, Learn, Practice, Performance, Profile and OTP login views.
- `supabase-schema.sql` — Supabase tables and baseline Row Level Security.
- `assets/team/` — team portraits cropped from the screenshots you supplied. Replace them with the original high-resolution portrait files when available.
- `assets/crest-placeholder.svg` — temporary crest graphic; replace with your official crest image.

## Team identification from the screenshot labels
1. Srushti Pawar
2. Kratika Kasera
3. Arpit Singhal
4. Amritendu Dwivedi
5. Ratnakar Mishra
6. Aditya Vikram
7. Uttkarsh Verma

The website uses the names and qualifications visible in your existing website screenshot. Please verify every qualification and designation before publishing.

## 1. Configure Supabase
1. Create/open your Supabase project.
2. In SQL Editor, run `supabase-schema.sql`.
3. In Project Settings → API, copy the Project URL and publishable key (or legacy anon key).
4. In `index.html`, replace `YOUR-PROJECT` and `YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY`.
5. In Authentication → URL Configuration, add your GitHub Pages URL to Site URL and Redirect URLs:
   `https://brilzo.github.io/Brilzo/`
6. In Authentication → Providers → Email, enable email OTP.
7. Configure SMTP under Authentication email settings. Use a verified sender/domain and your SMTP provider's credentials. Do not put SMTP credentials in HTML.
8. In the email template, use the OTP token variable `{{ .Token }}`. The page calls `verifyOtp` with `type: 'email'`.

## 2. Publish on GitHub Pages
1. Upload the contents of this folder (not the ZIP itself) to the repository's `Brilzo/` directory.
2. Keep `index.html` at the published folder root.
3. Commit and push. Open `https://brilzo.github.io/Brilzo/`.

## 3. Important content status
The Learn section currently contains a syllabus navigation outline and subtopic placeholders. The Practice section contains a small set of clearly labelled demonstration / PYQ-style questions. This is a functional website framework, NOT a complete verified NEET/CLAT notes-and-PYQ library. Before opening enrolment, add faculty-reviewed notes and verified questions for every official syllabus point. Never label an original practice question as an actual previous-year question unless its exam/year/source is recorded and checked.

## 4. Progress calculation
The dashboard records practice attempts locally and, when logged in and configured, inserts attempt summaries into `practice_attempts`. The weighted indicator uses topic weightage × accuracy. It is an estimate for learning analytics, not an official prediction. For production, use topic-level official weightages that add to the relevant exam total and avoid counting the same topic weightage repeatedly across multiple sessions.

## 5. Production security checklist
- Keep only the Supabase publishable/anon key in the browser. Never expose the service-role key.
- Do not trust localStorage for payment status or paid access.
- Do not unlock paid accounts from a user-entered UTR. Verify payments server-side through a payment gateway/webhook or manual admin approval.
- Add admin roles and admin-only database policies before creating a content upload panel.
- Add rate limits, CAPTCHA/abuse protection and a privacy policy before public launch.
- Supabase OTP email delivery depends on SMTP/provider configuration and sender verification; frontend code alone cannot make email arrive.
