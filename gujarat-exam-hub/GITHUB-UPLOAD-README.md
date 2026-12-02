# Gujarat Exam Hub – GitHub Upload Package

This package contains the application source files intended for a GitHub repository.

## Before uploading
- Do not add `.env.local`, `.env`, `.env.production`, database passwords, API tokens, or Supabase `service_role` keys.
- `.env.example` contains placeholders only. Add real values only in Vercel Project Settings → Environment Variables.
- `.gitignore` excludes local environment files, dependencies, build output, and Vercel local configuration.

## Deploy
Import this repository into Vercel. The project root is the folder containing `package.json`.

## Supabase
The SQL schema is in `supabase/schema.sql`. Review and apply it in your own Supabase project. Do not put secret keys in client-side code.
