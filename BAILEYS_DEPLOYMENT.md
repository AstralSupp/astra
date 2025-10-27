# Baileys API Deployment Guide

Complete guide to deploy and configure Baileys API for WhatsApp integration with your AstralSup chat platform.

## 🎯 Overview

**Baileys** is a WhatsApp Web library that connects directly to WhatsApp's servers. **Baileys API** (fazer-ai/baileys-api) wraps Baileys in a REST API, making it easy to integrate with Supabase Edge Functions.

### Architecture

```
┌─────────────────┐         ┌──────────────────┐         ┌─────────────────────┐
│   React App     │ ◄─────► │  Edge Functions  │ ◄─────► │  Baileys API Server │
│   (Frontend)    │  HTTP   │  (Supabase)      │   REST  │   (Docker/Node.js)  │
└─────────────────┘         └──────────────────┘         └─────────────────────┘
                                      │                             │
                                      ▼                             ▼
                              ┌──────────────────┐         ┌─────────────────┐
                              │  Supabase DB     │         │  WhatsApp Web   │
                              │  PostgreSQL      │         │     Servers     │
                              └──────────────────┘         └─────────────────┘
```

---

## 🚀 Deployment Options

### Option 1: Railway (Recommended - Easiest)

**Pros**: One-click deploy, free tier, persistent storage, automatic HTTPS
**Cost**: Free tier with $5 credits/month

#### Steps:

1. **Fork the Baileys API repo** (optional but recommended):
   ```bash
   git clone https://github.com/fazer-ai/baileys-api.git
   cd baileys-api
   ```

2. **Deploy to Railway**:
   - Go to [Railway.app](https://railway.app) and sign in with GitHub
   - Click **"New Project"** → **"Deploy from GitHub repo"**
   - Select `fazer-ai/baileys-api` (or your fork)
   - Railway will auto-detect Node.js and deploy

3. **Configure Environment Variables**:
   Click on your service → Variables tab → Add:
   ```
   PORT=3000
   NODE_ENV=production
   BAILEYS_API_KEY=your-secure-random-key-here
   ```

4. **Add Persistent Storage** (Important!):
   - Go to **Data** tab → **Add Volume**
   - Mount path: `/app/baileys_sessions`
   - This prevents re-scanning QR codes on restarts

5. **Generate Domain**:
   - Go to **Settings** → **Generate Domain**
   - Copy the URL (e.g., `https://baileys-api-production.up.railway.app`)

6. **Configure Webhook** (if supported by your Baileys fork):
   Add environment variable:
   ```
   WEBHOOK_URL=https://jsmdynqzouxfkcjwtjhj.supabase.co/functions/v1/whatsapp-webhook
   ```

---

### Option 2: Render

**Pros**: Free tier, easy deploy
**Cons**: Spins down after inactivity (paid tier avoids this)

#### Steps:

1. **Deploy to Render**:
   - Go to [Render.com](https://render.com)
   - Click **New → Web Service**
   - Connect `fazer-ai/baileys-api` from GitHub
   - Settings:
     - **Build Command**: `npm install`
     - **Start Command**: `npm start`
     - **Plan**: Free

2. **Environment Variables**:
   ```
   NODE_ENV=production
   PORT=3000
   BAILEYS_API_KEY=your-secure-key
   ```

3. **Add Persistent Disk**:
   - Go to **Disks** → **Add Disk**
   - Mount path: `/app/baileys_sessions`
   - Size: 1GB

4. **Copy the URL**: `https://your-service.onrender.com`

---

### Option 3: Docker Self-Hosted

**Pros**: Full control, no vendor lock-in
**Cons**: Requires server management, manual HTTPS setup

#### Prerequisites:
- VPS with Docker installed (e.g., DigitalOcean, AWS EC2, Hetzner)
- Domain with SSL certificate (use Caddy/Nginx for reverse proxy)

#### Steps:

1. **Clone and Build**:
   ```bash
   git clone https://github.com/fazer-ai/baileys-api.git
   cd baileys-api
   docker build -t baileys-api .
   ```

2. **Run with Docker Compose**:
   Create `docker-compose.yml`:
   ```yaml
   version: '3.8'
   services:
     baileys-api:
       image: baileys-api
       container_name: baileys-api
       restart: unless-stopped
       ports:
         - "3000:3000"
       environment:
         - NODE_ENV=production
         - PORT=3000
         - BAILEYS_API_KEY=your-secure-key
       volumes:
         - ./baileys_sessions:/app/baileys_sessions
   ```

3. **Start**:
   ```bash
   docker-compose up -d
   ```

4. **Setup Reverse Proxy with Caddy** (for HTTPS):
   Install Caddy, then add to `Caddyfile`:
   ```
   baileys.yourdomain.com {
       reverse_proxy localhost:3000
   }
   ```

   Start Caddy:
   ```bash
   caddy run
   ```

---

### Option 4: Vercel/Netlify (Not Recommended)

❌ **Not suitable** for Baileys API because:
- Serverless functions have timeout limits (10-60s)
- No persistent WebSocket connections
- Session storage issues

Use Railway, Render, or self-hosted instead.

---

## ⚙️ Configure Supabase Secrets

After deploying Baileys API, add these secrets to your Supabase project:

### 1. Go to Supabase Dashboard:
- Project: **dexussupply Project** (`jsmdynqzouxfkcjwtjhj`)
- Navigate to **Edge Functions** → **Manage Secrets**

### 2. Add Secrets:

| Secret Name | Value | Example |
|-------------|-------|---------|
| `BAILEYS_API_URL` | Your Baileys API base URL (no trailing slash) | `https://baileys-api-production.up.railway.app` |
| `BAILEYS_API_KEY` | API key you set in Baileys deployment | `my-secure-key-12345` |

### 3. Verify Secrets:
```bash
cd supabase
npx supabase secrets list
```

---

## 🧪 Testing the Integration

### 1. Health Check:
```bash
curl https://your-baileys-api-url/health
# Expected: {"status":"ok"}
```

### 2. Test QR Generation (via your app):
1. Go to **Settings** → **Add Inbox**
2. Enter inbox name and phone number (e.g., `+5511999999999`)
3. Click **Generate QR Code**
4. Scan with WhatsApp mobile app
5. Wait for "Connected!" notification

### 3. Send Test Message:
Once connected, send a message from WhatsApp mobile to the connected number. It should appear in your app's Dashboard within seconds.

---

## 📊 Monitoring & Logs

### Railway:
- **View Logs**: Project → **Deployments** → Click latest deployment → **View Logs**
- **Metrics**: Built-in CPU/memory usage graphs

### Render:
- **Logs**: Service → **Logs** tab (live tail)
- **Metrics**: Service → **Metrics**

### Docker:
```bash
# View logs
docker logs -f baileys-api

# Container stats
docker stats baileys-api
```

### Supabase Edge Functions:
```bash
# View function logs
npx supabase functions logs whatsapp-connect
npx supabase functions logs whatsapp-webhook
```

---

## 🔒 Security Best Practices

### 1. API Key Protection:
- ✅ Use strong random keys (min 32 characters)
- ✅ Store in environment variables, never in code
- ✅ Rotate keys periodically
- ❌ Don't commit keys to Git

### 2. HTTPS Only:
- ✅ Always use HTTPS URLs in production
- ✅ Railway/Render provide this automatically
- ✅ Self-hosted: Use Caddy/Nginx with Let's Encrypt

### 3. Webhook Security:
- Consider adding webhook signature verification
- Whitelist Supabase IPs if possible

### 4. Rate Limiting:
- Implement rate limits to prevent abuse
- Most hosting providers offer built-in DDoS protection

---

## 🐛 Troubleshooting

### QR Code Not Generated

**Symptoms**: Edge function returns error or no QR code

**Solutions**:
1. Check Baileys API is running:
   ```bash
   curl https://your-baileys-api-url/health
   ```
2. Verify `BAILEYS_API_URL` secret is set correctly (no trailing slash)
3. Check Edge Function logs:
   ```bash
   npx supabase functions logs whatsapp-connect
   ```

### Connection Drops Frequently

**Symptoms**: WhatsApp disconnects after a few hours/days

**Solutions**:
1. **Add persistent storage** (most common fix):
   - Railway: Add volume mounted to `/app/baileys_sessions`
   - Render: Add disk
   - Docker: Ensure volume is mapped
2. Ensure container doesn't restart automatically
3. Check for WhatsApp Web API changes (update Baileys library)

### Messages Not Appearing

**Symptoms**: Sent messages don't show up in dashboard

**Solutions**:
1. Check webhook is configured:
   ```bash
   # In Baileys API environment
   WEBHOOK_URL=https://jsmdynqzouxfkcjwtjhj.supabase.co/functions/v1/whatsapp-webhook
   ```
2. Verify webhook function is deployed:
   ```bash
   npx supabase functions list
   ```
3. Check webhook logs for errors:
   ```bash
   npx supabase functions logs whatsapp-webhook
   ```
4. Test webhook manually:
   ```bash
   curl -X POST https://jsmdynqzouxfkcjwtjhj.supabase.co/functions/v1/whatsapp-webhook \
     -H "Content-Type: application/json" \
     -d '{"event":"test","phoneNumber":"+5511999999999","data":{}}'
   ```

### Can't Send Outbound Messages

**Symptoms**: Sending messages fails or times out

**Solutions**:
1. Verify inbox is connected (check `inboxes.whatsapp_connected = true`)
2. Check phone number format (include country code, no spaces)
3. Verify `whatsapp-send-message` function is deployed:
   ```bash
   npx supabase functions list
   ```
4. Check function logs for API errors:
   ```bash
   npx supabase functions logs whatsapp-send-message
   ```

---

## 🔄 Updating Baileys

Baileys is actively maintained. Update regularly for bug fixes and new features:

### Railway/Render:
1. Redeploy from GitHub (pulls latest code automatically)

### Docker:
```bash
cd baileys-api
git pull origin main
docker-compose build
docker-compose up -d
```

### Breaking Changes:
- Check [Baileys changelog](https://github.com/WhiskeySockets/Baileys/releases)
- Test in staging environment first
- Update webhook handlers if event structure changes

---

## 📈 Scaling

### For High Volume (100+ conversations):

1. **Use Railway Pro or Render Paid**:
   - More CPU/memory
   - No cold starts
   - Better uptime SLA

2. **Multiple Baileys Instances**:
   - Deploy one instance per 50-100 connections
   - Use load balancer (Railway/Render handle this)

3. **Database Optimization**:
   - Add indexes to frequently queried fields (done in migrations)
   - Use Supabase connection pooling

4. **Redis for Session Storage** (advanced):
   - Store Baileys sessions in Redis instead of filesystem
   - Requires custom Baileys API fork

---

## 💰 Cost Breakdown

| Service | Free Tier | Paid Tier | Recommended For |
|---------|-----------|-----------|-----------------|
| **Railway** | $5 credits/month | $5+/month usage | Production (small-medium) |
| **Render** | 750 hours/month (sleeps) | $7/month (always on) | Development / Testing |
| **Self-Hosted** | VPS $5-20/month | Custom | Large scale / Full control |
| **Supabase** | 500MB DB, 50k MAU free | $25/month Pro | Included in project |

**Typical Monthly Cost for Small Business:**
- Baileys API (Railway): $5-10
- Supabase: $0 (free tier) or $25 (Pro)
- **Total**: $5-35/month

---

## 🎓 Next Steps

1. ✅ Deploy Baileys API using one of the options above
2. ✅ Configure Supabase secrets
3. ✅ Test QR code connection
4. ✅ Send/receive test messages
5. ✅ Monitor logs for any issues
6. ✅ Set up monitoring/alerts (optional)

**Need Help?**
- Baileys API: https://github.com/fazer-ai/baileys-api
- Baileys Library: https://github.com/WhiskeySockets/Baileys
- Supabase Docs: https://supabase.com/docs
- Railway Docs: https://docs.railway.app

---

## 📝 Quick Reference

### Important URLs:
- **Supabase Project**: https://jsmdynqzouxfkcjwtjhj.supabase.co
- **Edge Functions**: https://jsmdynqzouxfkcjwtjhj.supabase.co/functions/v1/
- **Baileys API Health**: https://your-baileys-api-url/health

### Environment Variables Summary:

**Baileys API:**
```
NODE_ENV=production
PORT=3000
BAILEYS_API_KEY=your-secure-key
WEBHOOK_URL=https://jsmdynqzouxfkcjwtjhj.supabase.co/functions/v1/whatsapp-webhook
```

**Supabase Secrets:**
```
BAILEYS_API_URL=https://your-baileys-api-url
BAILEYS_API_KEY=your-secure-key
```

**Frontend (.env.local):**
```
VITE_SUPABASE_URL=https://jsmdynqzouxfkcjwtjhj.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

---

**✨ You're all set! Deploy Baileys API and start connecting WhatsApp to your chat platform.**

