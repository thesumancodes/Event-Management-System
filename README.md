# Gatherly — Full Event Management System

Gatherly is a responsive event discovery and management app built for the AWS Build Sprint brief. Participants can browse, search, filter, and register for events. Organisers can publish events and review registration counts in a small dashboard.

## Run locally

This is a static app with no build step or package installation. Open `index.html` in a browser, or serve the project directory with any static file server.

## Features

- Browse upcoming events and filter by category or search by keyword.
- View event details, capacity, host, time, and location.
- Register for events and manage your saved plans.
- Create and publish events in Organizer Studio.
- See attendee counts and event capacity in the organiser dashboard.
- Responsive desktop and mobile navigation.
- Event data and registrations persist in the current browser using local storage.
- Deployable to Vercel as a static site.

## Demo behaviour

This MVP keeps event data in browser local storage. Registration is a local demo flow; a production multi-user version would connect authentication, event storage, and registration records to a backend service.

## Deploy to Vercel

Import this repository in Vercel and deploy with the default static project settings. No build command or output directory is required.

