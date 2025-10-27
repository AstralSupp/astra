# 🚀 Quick Start Guide - AstralSup Chat Platform

## What You Have Now

A **complete Chatwoot-like chat platform** with WhatsApp integration via Baileys API.

### ✨ Features:
- ✅ WhatsApp message sending/receiving
- ✅ Media support (images, videos, documents, audio)
- ✅ Read receipts & delivery status
- ✅ Typing indicators
- ✅ Real-time updates
- ✅ Multi-inbox support
- ✅ Connection monitoring

---

## 🎯 Setup in 3 Steps

### 1. Start Development Server
```bash
npm run dev
```
App runs at: http://localhost:8080

### 2. Deploy Baileys API
**Choose Railway (easiest):**
1. Go to [railway.app](https://railway.app)
2. New Project → Deploy from GitHub
3. Select `fazer-ai/baileys-api`
4. Add environment variables:
   ```
   NODE_ENV=production
   PORT=3000
   BAILEYS_API_KEY=my-secret-key-12345
   ```
5. Add volume: `/app/baileys_sessions`
6. Copy the generated URL

### 3. Configure Supabase
1. Go to [Supabase Dashboard](https://supabase.com/dashboard/project/jsmdynqzouxfkcjwtjhj)
2. Edge Functions → Manage Secrets
3. Add:
   - `BAILEYS_API_URL` = `https://your-baileys.railway.app`
   - `BAILEYS_API_KEY` = `my-secret-key-12345`

---

## 🧪 Test It

### Connect WhatsApp:
1. Open app at http://localhost:8080
2. Sign up/Sign in
3. Go to **Settings** → **Add Inbox**
4. Enter:
   - Name: "Support WhatsApp"
   - Phone: "+5511999999999" (your number with country code)
5. Click **Generate QR Code**
6. Scan QR with WhatsApp mobile app
7. Wait for "Connected!" 🎉

### Send Messages:
1. Send a WhatsApp message from your phone to the connected number
2. Message appears in **Dashboard** within seconds
3. Click the conversation
4. Type a reply and hit Enter
5. Check your phone - you'll receive it!

---

## 📁 Project Structure

```
astralsup/
├── src/
│   ├── hooks/              # Custom React hooks
│   │   ├── useConversations.ts
│   │   ├── useWhatsAppMessages.ts
│   │   └── useWhatsAppReconnect.ts
│   ├── pages/              # Main pages
│   │   ├── Auth.tsx        # Login/Signup
│   │   ├── Dashboard.tsx   # Conversations & messages
│   │   └── Settings.tsx    # WhatsApp connection
│   └── components/
│       └── dashboard/
│           └── MessageThread.tsx  # Chat UI
├── supabase/
│   ├── functions/          # Edge Functions
│   │   ├── whatsapp-connect/
│   │   ├── whatsapp-webhook/
│   │   └── whatsapp-send-message/
│   └── migrations/         # Database schema
├── BAILEYS_DEPLOYMENT.md   # Full deployment guide
├── IMPLEMENTATION_COMPLETE.md  # What was built
└── .env.local              # Environment variables
```

---

## 🔑 Environment Variables

### Frontend (.env.local):
```
VITE_SUPABASE_URL=https://jsmdynqzouxfkcjwtjhj.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

### Baileys API (Railway):
```
NODE_ENV=production
PORT=3000
BAILEYS_API_KEY=your-secure-key
```

### Supabase Secrets:
```
BAILEYS_API_URL=https://your-baileys-api.railway.app
BAILEYS_API_KEY=your-secure-key
```

---

## 🐛 Troubleshooting

**QR Code not showing?**
- Check Baileys API is running: `curl https://your-baileys-api-url/health`
- Verify `BAILEYS_API_URL` in Supabase secrets (no trailing slash)

**Messages not appearing?**
- Check Edge Function logs: `npx supabase functions logs whatsapp-webhook`
- Verify webhook is configured in Baileys API

**Can't send messages?**
- Make sure inbox shows as "Connected" in Settings
- Check phone number format: `+[country code][number]` (no spaces)

---

## 📚 Documentation

- **Full Deployment Guide**: `BAILEYS_DEPLOYMENT.md`
- **Implementation Details**: `IMPLEMENTATION_COMPLETE.md`
- **Baileys Library**: https://github.com/WhiskeySockets/Baileys
- **Baileys API**: https://github.com/fazer-ai/baileys-api
- **Supabase Docs**: https://supabase.com/docs

---

## 🎨 Customization

### Change App Name:
Edit `index.html` line 7:
```html
<title>Your App Name</title>
```

### Update Branding:
- Logo: `AppSidebar.tsx` (line 18)
- Colors: `tailwind.config.ts`
- Theme: `src/index.css`

### Add New Features:
- Check `IMPLEMENTATION_COMPLETE.md` → "Optional Enhancements"
- All hooks are in `src/hooks/`
- Edge functions in `supabase/functions/`

---

## 💰 Cost

**For small business (< 100 conversations/day):**
- Baileys API (Railway): **$5-10/month**
- Supabase: **$0** (free tier) or **$25/month** (Pro)
- **Total: $5-35/month**

**Free tier includes:**
- 500MB database
- 50k monthly active users
- 2GB file storage

---

## ✅ What's Next?

1. **Deploy Baileys API** (see step 2 above)
2. **Test connection** (scan QR code)
3. **Send test messages** (both ways)
4. **Deploy to production** (`npm run build` → upload `dist/`)

**Optional:**
- Set up custom domain
- Add team members
- Configure chatbot responses
- Enable analytics

---

## 🆘 Need Help?

**Check logs:**
```bash
# Edge Functions
npx supabase functions logs whatsapp-connect
npx supabase functions logs whatsapp-webhook

# Railway (in dashboard)
Deployments → View Logs
```

**Database queries:**
```sql
-- Check active connections
SELECT * FROM whatsapp_sessions WHERE connected = true;

-- Recent messages
SELECT * FROM messages ORDER BY created_at DESC LIMIT 20;
```

---

**🎉 You're all set! Deploy Baileys API and start chatting via WhatsApp!**

