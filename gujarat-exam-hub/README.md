# Gujarat Exam Hub — Phase 1

Gujarati + English, free government exam preparation platform built with Next.js App Router and Supabase.

## Included in Phase 1
- Responsive public homepage and exam category cards
- Navigation, footer and Gujarati-first UI
- Supabase email/password registration and login
- Student dashboard protected by server-side auth check
- Admin route protected by profile role check
- Supabase SQL schema for profiles, departments, exams and job notifications
- RLS policies and automatic profile creation trigger

## Requirements
- Node.js 20.9+
- npm
- Supabase project (free tier is suitable for initial development)

## Run locally

```bash
npm install
cp .env.example .env.local
```

Fill `.env.local` with the Supabase Project URL and anon/publishable key from Supabase Project Settings → API.

Run `supabase/schema.sql` in Supabase Dashboard → SQL Editor. Then start:

```bash
npm run dev
```

Open http://localhost:3000.

## Supabase Auth settings
- Authentication → Providers → Email: enable Email provider.
- For local testing, you may turn off email confirmation; for a public launch, keep confirmation enabled and configure SMTP.
- Authentication → URL Configuration: add `http://localhost:3000/auth/callback` to allowed redirect URLs.
- For production, add your deployed domain callback URL as well.

## Make the first admin
1. Register your own account through `/register`.
2. In Supabase SQL Editor, run:

```sql
update public.profiles
set role = 'admin'
where id = (select id from auth.users where email = 'YOUR_EMAIL_HERE');
```

Replace the email with your own. Never allow users to choose their own role.

## Deploy free to Vercel
1. Push this project to a private/public GitHub repository.
2. Import the repository into Vercel.
3. Add `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` in Vercel Environment Variables.
4. Deploy.
5. Add `https://YOUR-DOMAIN/auth/callback` to Supabase Auth allowed redirect URLs.

Vercel and Supabase free plans have usage limits and may change. A custom domain is generally paid.

## Important production notes
- Never put the Supabase `service_role` key in frontend code or `NEXT_PUBLIC_*` variables.
- Admin roles must be assigned only by the project owner in Supabase.
- The homepage currently uses clearly generic placeholder job update cards; do not treat them as live vacancies.
- Phase 2 will add syllabus/content management; Phase 3 question bank; Phase 4 CBT test engine; Phase 5 live job publishing and alerts.
