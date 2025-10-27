# Waha WhatsApp Integration Setup

This guide explains how to set up Waha (WhatsApp HTTP API) for your WhatsApp integration.

## What is Waha?

Waha is an open-source WhatsApp HTTP API that wraps the Baileys library. It provides a simple REST API, making it perfect for integrating WhatsApp without managing complex WebSocket connections or Node.js code.

**Benefits:**
- ✅ Simple REST API
- ✅ Works with Edge Functions (no Node.js needed on your side)
- ✅ Docker-based deployment
- ✅ Free and open-source
- ✅ Handles session management automatically

## Architecture

```
┌─────────────────┐         ┌──────────────────┐         ┌─────────────────┐
│   Lovable App   │ ◄─────► │  Edge Functions  │ ◄─────► │  Waha Service   │
│   (Frontend)    │         │    (Deno)        │   API   │   (Docker)      │
└─────────────────┘         └──────────────────┘         └─────────────────┘
                                      │                            │
                                      ▼                            ▼
                              ┌──────────────────┐         ┌─────────────────┐
                              │  Supabase DB     │         │  WhatsApp Web   │
                              └──────────────────┘         └─────────────────┘
```

## Quick Deploy (5 minutes)

### Option 1: Railway (Recommended - Easiest)

1. **Deploy Waha to Railway:**
   - Go to [Railway.app](https://railway.app) and sign in
   - Click "New Project" → "Empty Project"
   - Click "Add Service" → "Docker Image"
   - Enter image: `devlikeapro/waha`
   - Click "Add"

2. **Configure Environment (Optional):**
   - Click on your service
   - Go to "Variables" tab
   - Add `WHATSAPP_API_KEY` with a secure random string (protects your API)
   - Example: `my-secret-key-12345`

3. **Get Your URL:**
   - Go to "Settings" tab
   - Click "Generate Domain"
   - Copy the domain (e.g., `your-app.up.railway.app`)

4. **Add to Lovable:**
   - In Lovable, I'll help you add the secrets when you're ready
   - You'll need to add `WAHA_URL` (your Railway URL)
   - Optional: `WAHA_API_KEY` (if you set one)

### Option 2: Render

1. **Deploy to Render:**
   - Go to [Render.com](https://render.com)
   - Click "New" → "Web Service"
   - Choose "Deploy an existing image from a registry"
   - Image URL: `devlikeapro/waha`
   - Plan: Free

2. **Configure:**
   - Add environment variable `WHATSAPP_API_KEY` (optional but recommended)
   - Copy your Render URL

3. **Add to Lovable:**
   - Add secret `WAHA_URL` with your Render URL
   - Add secret `WAHA_API_KEY` if you set one

### Option 3: Self-Hosted with Docker

```bash
# Run Waha locally or on your server
docker run -d \
  -p 3000:3000 \
  -e WHATSAPP_API_KEY=your-secret-key \
  --name waha \
  devlikeapro/waha

# Your Waha will be available at http://localhost:3000
# For production, use a domain with HTTPS
```

## Setup in Lovable

After deploying Waha, you need to configure two secrets in your Lovable project:

1. **WAHA_URL** (Required)
   - Your Waha deployment URL
   - Example: `https://your-app.up.railway.app`
   - Important: Include `https://` but NO trailing slash

2. **WAHA_API_KEY** (Optional but recommended)
   - The API key you set in Waha
   - Leave empty if you didn't set one
   - Recommended for production

**I can help you add these secrets now if you have them ready!**

## How It Works

1. **QR Code Generation:**
   - User clicks "Connect WhatsApp" in Settings
   - Edge function calls Waha API to start session
   - Waha generates QR code
   - User scans with WhatsApp mobile app

2. **Connection:**
   - Waha establishes connection with WhatsApp
   - Sends webhook to your edge function
   - Database updated with connection status

3. **Messages:**
   - Incoming messages received by Waha
   - Waha sends webhook to your edge function
   - Edge function saves to database
   - Real-time updates in your app

## Testing the Integration

1. Go to Settings page in your app
2. Click "Add Inbox" → WhatsApp
3. Enter inbox name
4. Click "Connect WhatsApp"
5. Scan QR code with WhatsApp mobile app
6. Wait for "Connected" status

## Troubleshooting

### QR Code Not Showing
- Check Waha is running: visit `https://your-waha-url/api/health`
- Check `WAHA_URL` secret is set correctly
- Look at edge function logs in Lovable

### Connection Fails
- Ensure WhatsApp mobile has internet
- QR code expires after 2 minutes - regenerate if needed
- Check Waha logs in Railway/Render dashboard

### Messages Not Appearing
- Verify webhook URL is accessible
- Check edge function logs
- Ensure database tables exist

### API Key Errors
- Ensure `WAHA_API_KEY` matches in both Waha and Lovable
- Leave empty on both sides if not using authentication

## API Endpoints

Your Waha service provides these endpoints:

- `POST /api/sessions/start` - Start new WhatsApp session
- `GET /api/screenshots/:session` - Get QR code
- `GET /api/sessions/:session` - Check session status
- `POST /api/sessions/:session/stop` - Stop session
- `POST /api/sendText` - Send text message
- `GET /api/health` - Health check

## Security Best Practices

✅ **DO:**
- Set a strong `WHATSAPP_API_KEY`
- Use HTTPS URLs
- Keep Waha updated
- Monitor webhook calls

❌ **DON'T:**
- Expose Waha publicly without API key
- Share your API keys
- Use HTTP in production
- Store credentials in code

## Scaling

For production with multiple WhatsApp connections:

1. **Persistent Storage:**
   - Mount volume for session data in Docker
   - Prevents re-scanning QR on restarts

2. **Monitoring:**
   - Set up uptime monitoring (UptimeRobot, etc.)
   - Monitor webhook delivery

3. **Backup:**
   - Regular backups of session data
   - Document recovery procedures

## Cost

- **Waha:** Free and open-source
- **Railway Free Tier:** $5 free credits/month
- **Render Free Tier:** 750 hours/month
- **Total:** $0-5/month for small usage

## Next Steps

1. Deploy Waha using one of the options above
2. Add secrets to Lovable project
3. Test connection in Settings page
4. Start receiving WhatsApp messages!

Need help? Check the edge function logs or Waha documentation at https://waha.devlike.pro
