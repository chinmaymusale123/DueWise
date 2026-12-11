# DueWise

DueWise is a student assignment planner for organizing course deadlines, study time, and academic progress. It includes an assignment dashboard, calendar, analytics, notifications, profile preferences, and an AI study coach.

## Features

- Create, edit, complete, and delete assignments
- Review deadlines in calendar and analytics views
- Generate study suggestions with the Gemini-powered assistant
- Sign in and sync assignments with Supabase
- Customize subjects, profile preferences, and the app theme

## Requirements

- Node.js 20 or later
- npm
- A Gemini API key to use the AI assistant
- A Supabase project to enable authentication and cloud assignment storage

## Getting started

```sh
npm install
cp .env.example .env
npm run dev
```

Open the local URL printed by the server (usually `http://localhost:3000`).

On Windows PowerShell, copy the example environment file with:

```powershell
Copy-Item .env.example .env
```

Set the following values in `.env` as needed:

| Variable | Required for | Description |
| --- | --- | --- |
| `GEMINI_API_KEY` | AI assistant | Server-side Gemini API key |
| `GEMINI_MODEL` | AI assistant | Gemini model name; defaults to `gemini-3.5-flash-lite` |
| `VITE_SUPABASE_URL` | Authentication and cloud assignments | Supabase project URL |
| `VITE_SUPABASE_ANON_KEY` | Authentication and cloud assignments | Supabase publishable/anon key |

The Supabase anon key is intended for browser use; protect user data with the included row-level security policies. Do not put a Supabase service-role key in a `VITE_` variable or expose it to the browser.

Apply the assignments schema and row-level security policies to your Supabase project using the migration:

```text
supabase/migrations/20261209193100_create_assignments.sql
```

When Supabase is not configured, the app can be explored without signing in, but cloud assignment operations and account authentication are unavailable.

## Development commands

| Command | Description |
| --- | --- |
| `npm run dev` | Start the Express server with Vite middleware |
| `npm run lint` | Run the TypeScript type check |
| `npm test` | Run the Vitest test suite |
| `npm run build` | Create the production frontend in `dist/` |
| `npm run preview` | Preview the production build with Vite |
| `npm start` | Start the Express server |

## API endpoints

- `GET /api/health` - server health check
- `GET /api/integrations/status` - reports configured integrations
- `POST /api/chat` - sends a study-coaching request
- `POST /api/ai/chat` - alias for the chat endpoint

The repository includes Vercel configuration for the Vite frontend and serverless API handlers.

## Project layout

- `src/pages/` - application screens
- `src/context/` - shared application and theme state
- `src/services/` - browser-side integration clients
- `server/` - Express-side Gemini and Supabase logic
- `api/` - serverless API handlers
- `supabase/migrations/` - database schema and security policies
