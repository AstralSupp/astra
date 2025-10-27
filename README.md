# Welcome to your Lovable project

## Project info

**URL**: https://lovable.dev/projects/b186b74e-1b5f-453a-9d8e-ec9d2d5bd9c5

## How can I edit this code?

There are several ways of editing your application.

**Use Lovable**

Simply visit the [Lovable Project](https://lovable.dev/projects/b186b74e-1b5f-453a-9d8e-ec9d2d5bd9c5) and start prompting.

Changes made via Lovable will be committed automatically to this repo.

**Use your preferred IDE**

If you want to work locally using your own IDE, you can clone this repo and push changes. Pushed changes will also be reflected in Lovable.

The only requirement is having Node.js & npm installed - [install with nvm](https://github.com/nvm-sh/nvm#installing-and-updating)

Follow these steps:

```sh
# Step 1: Clone the repository using the project's Git URL.
git clone <YOUR_GIT_URL>

# Step 2: Navigate to the project directory.
cd <YOUR_PROJECT_NAME>

# Step 3: Install the necessary dependencies.
npm i

# Step 4: Start the development server with auto-reloading and an instant preview.
npm run dev
```

**Edit a file directly in GitHub**

- Navigate to the desired file(s).
- Click the "Edit" button (pencil icon) at the top right of the file view.
- Make your changes and commit the changes.

**Use GitHub Codespaces**

- Navigate to the main page of your repository.
- Click on the "Code" button (green button) near the top right.
- Select the "Codespaces" tab.
- Click on "New codespace" to launch a new Codespace environment.
- Edit files directly within the Codespace and commit and push your changes once you're done.

## What technologies are used for this project?

This project is built with:

- Vite
- TypeScript
- React
- shadcn-ui
- Tailwind CSS

## Environment and Secrets (Supabase + Baileys)

**1. Frontend (.env.local)** – Create this file in project root:

```
VITE_SUPABASE_URL=https://jsmdynqzouxfkcjwtjhj.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImpzbWR5bnF6b3V4Zmtjand0amhqIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE0NjIzMzMsImV4cCI6MjA3NzAzODMzM30.1SVS0ytWSsvPCbA8cwjnkRlNbSeHoNUssJ6RqDaUCRY
```

**2. Supabase Edge Functions Secrets** (Dashboard → Edge Functions → Secrets):

- `BAILEYS_API_URL` – your Baileys API server URL (e.g. https://baileys.example.com)
- `BAILEYS_API_KEY` – optional API key if your server enforces it

**3. Already deployed**: `whatsapp-connect` and `whatsapp-webhook` are live on project `jsmdynqzouxfkcjwtjhj`.

## How can I deploy this project?

Simply open [Lovable](https://lovable.dev/projects/b186b74e-1b5f-453a-9d8e-ec9d2d5bd9c5) and click on Share -> Publish.

## Can I connect a custom domain to my Lovable project?

Yes, you can!

To connect a domain, navigate to Project > Settings > Domains and click Connect Domain.

Read more here: [Setting up a custom domain](https://docs.lovable.dev/features/custom-domain#custom-domain)
