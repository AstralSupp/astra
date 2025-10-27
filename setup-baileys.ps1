# Baileys API Setup Helper Script
# Run this after deploying Baileys API to Railway

Write-Host "=== Baileys API Setup Helper ===" -ForegroundColor Green
Write-Host ""

# Get Baileys API URL
Write-Host "Step 1: Enter your Baileys API URL from Railway" -ForegroundColor Yellow
Write-Host "Example: https://baileys-api-production-xxxx.up.railway.app" -ForegroundColor Gray
$baileysUrl = Read-Host "Baileys API URL"

# Remove trailing slash if present
$baileysUrl = $baileysUrl.TrimEnd('/')

# Get API Key
Write-Host ""
Write-Host "Step 2: Enter your Baileys API Key" -ForegroundColor Yellow
Write-Host "This is the BAILEYS_API_KEY you set in Railway environment variables" -ForegroundColor Gray
$apiKey = Read-Host "API Key"

# Test the connection
Write-Host ""
Write-Host "Step 3: Testing connection to Baileys API..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "$baileysUrl/health" -Method Get -ErrorAction Stop
    Write-Host "✅ Baileys API is reachable!" -ForegroundColor Green
    Write-Host "Response: $($response.Content)" -ForegroundColor Gray
} catch {
    Write-Host "❌ Could not reach Baileys API at $baileysUrl/health" -ForegroundColor Red
    Write-Host "Error: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please check:" -ForegroundColor Yellow
    Write-Host "1. Railway deployment is active" -ForegroundColor Gray
    Write-Host "2. Domain was generated in Railway settings" -ForegroundColor Gray
    Write-Host "3. URL is correct (no typos, no trailing slash)" -ForegroundColor Gray
    exit 1
}

# Set Supabase secrets
Write-Host ""
Write-Host "Step 4: Setting Supabase secrets..." -ForegroundColor Yellow
Write-Host "You'll need to run these commands manually:" -ForegroundColor Gray
Write-Host ""
Write-Host "cd supabase" -ForegroundColor Cyan
Write-Host "npx supabase secrets set BAILEYS_API_URL=$baileysUrl --project-ref jsmdynqzouxfkcjwtjhj" -ForegroundColor Cyan
Write-Host "npx supabase secrets set BAILEYS_API_KEY=$apiKey --project-ref jsmdynqzouxfkcjwtjhj" -ForegroundColor Cyan
Write-Host ""
Write-Host "Or go to Supabase Dashboard and add them manually:" -ForegroundColor Gray
Write-Host "https://supabase.com/dashboard/project/jsmdynqzouxfkcjwtjhj/settings/functions" -ForegroundColor Cyan
Write-Host ""
Write-Host "Secrets to add:" -ForegroundColor Yellow
Write-Host "  BAILEYS_API_URL = $baileysUrl" -ForegroundColor White
Write-Host "  BAILEYS_API_KEY = $apiKey" -ForegroundColor White
Write-Host ""
Write-Host "✨ Setup information ready! Add the secrets to Supabase." -ForegroundColor Green

