# Gatherly — Full Event Management System

Gatherly is a responsive event discovery and management app built for the AWS Build Sprint brief. Participants can browse, search, filter, and register for events. Organisers can publish events and review registration counts in a small dashboard.

Live demo: https://event-management-system-lake-sigma.vercel.app/

## Run locally

This is a static app with no build step or package installation. Open `index.html` in a browser, or serve the project directory with any static file server.

## Features

- Browse upcoming events and filter by category or search by keyword.
- View event details, capacity, host, time, and location.
- Register for events and manage your saved plans.
- Collect a participant name and email for each registration.
- Create and publish events in Organizer Studio.
- Review the guest list and download it as a CSV file.
- See attendee counts and event capacity in the organiser dashboard.
- Responsive desktop and mobile navigation.
- Event data and registrations persist in the current browser using local storage.
- Deployable to Vercel as a static site.

## Demo behaviour

This MVP keeps event data and registration details in the current browser's local storage. The guest list stays in that browser and does not sync between visitors or devices. A shared multi-user version needs authentication and a hosted database such as Supabase.

## Deploy to Vercel

Import this repository in Vercel and deploy with the default static project settings. No build command or output directory is required.

