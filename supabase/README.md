# Supabase setup (required for shared data)

This project needs a Supabase project before live shared database access can be enabled.

1. Create a project at https://supabase.com/dashboard (save the database password privately).
2. In **Project Settings → API Keys**, copy the **Project URL** and the **Publishable key** (older projects may call it `anon`). Never use or share the `service_role` / secret key in browser code.
3. Open **SQL Editor**, paste and run `supabase/schema.sql` from this repository.
4. Send the Project URL and publishable/anon key to the maintainer so they can wire the frontend and deploy.

The schema requires signed-in users for creating events and registrations. Event details are public; guest names/emails are visible only to the guest and the event owner under Row Level Security.

