# Gatherly — Full Event Management System

Gatherly is a responsive event discovery and management app built for the AWS Build Sprint brief.

Live demo: https://event-management-system-lake-sigma.vercel.app/

## Features
- Discover, search, and filter events stored in Supabase.
- Register and manage plans with passwordless email sign-in.
- Create events in Organizer Studio.
- Review the guest list and download a CSV.
- Responsive desktop and mobile layouts.

## Database and security
The app uses Supabase Auth and Postgres. `supabase/schema.sql` creates events and registrations with Row Level Security. `supabase/seed-and-counts.sql` adds sample events and maintains capacity counts. Browser code uses only the Supabase publishable key; never place a service-role/secret key in the frontend.

Email links return to the deployed Vercel URL configured in Supabase Auth. The first email sign-in may require opening the link from the same browser/device to keep the session.

## Local run
Serve this folder with any static file server. Supabase client setup lives in `supabase-config.js`.

## Deploy
The repository is a static Vercel site; no build command is required.

