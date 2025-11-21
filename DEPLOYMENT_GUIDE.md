# Complete Deployment Guide: n8n with FFmpeg on Render.com

## 📋 Overview

This guide will walk you through deploying n8n with FFmpeg support on Render.com using the custom Dockerfile.

**Time Required:** 25-30 minutes
**Cost:** Free (Render.com free tier)

---

## 🚀 Step-by-Step Deployment

### Step 1: Create GitHub Repository

#### Option A: Using GitHub Website

1. **Go to GitHub**: https://github.com
2. **Create new repository**:
   - Click the **"+"** icon (top right) → **New repository**
   - Repository name: `n8n-render-ffmpeg`
   - Description: `n8n with FFmpeg for video automation on Render.com`
   - Visibility: **Public** or **Private** (both work)
   - ✅ Check **"Add a README file"** (we'll replace it)
   - Click **Create repository**

3. **Upload files to repository**:
   - Click **"Add file"** → **"Upload files"**
   - Drag and drop these files from `C:\Users\Default.DESKTOP-5CF093R\n8nworkflow\.claude\n8n-render-ffmpeg\`:
     - `Dockerfile`
     - `.dockerignore`
     - `.gitignore`
     - `README.md`
   - Click **"Commit changes"**

#### Option B: Using Git Command Line (Alternative)

If you have Git installed:

```powershell
cd C:\Users\Default.DESKTOP-5CF093R\n8nworkflow\.claude\n8n-render-ffmpeg

# Initialize git repository
git init

# Add all files
git add .

# Commit files
git commit -m "Initial commit: n8n with FFmpeg"

# Add GitHub remote (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/n8n-render-ffmpeg.git

# Push to GitHub
git branch -M main
git push -u origin main
```

---

### Step 2: Connect Repository to Render.com

1. **Log in to Render.com**:
   - Go to: https://render.com
   - Sign in with your account

2. **Go to your existing n8n service** OR **create new service**:

   **Option A - Update Existing Service (Recommended):**
   - Dashboard → Click on your n8n service
   - Go to **Settings** (left sidebar)

   **Option B - Create New Service:**
   - Dashboard → **New +** → **Web Service**
   - Choose **"Build and deploy from a Git repository"**

3. **Connect GitHub repository**:
   - Click **"Connect account"** (if not connected)
   - Authorize Render to access GitHub
   - Select repository: `n8n-render-ffmpeg`
   - Click **"Connect"**

---

### Step 3: Configure Build Settings

In Render.com service settings:

#### Build & Deploy Section

1. **Name**: `n8n-ffmpeg` (or keep existing name)
2. **Region**: Choose closest to you
3. **Branch**: `main` (or `master`)
4. **Root Directory**: Leave blank
5. **Environment**: `Docker`
6. **Dockerfile Path**: `Dockerfile`
7. **Docker Build Context Directory**: `.`
8. **Docker Command**: Leave blank (uses default from Dockerfile)

#### Plan Selection

- **Free**: 512 MB RAM, 0.1 CPU (good for testing)
- **Starter ($7/month)**: 512 MB RAM, 0.5 CPU (better performance)
- **Standard ($25/month)**: 2 GB RAM, 1 CPU (recommended for production)

**For testing, start with Free tier.**

---

### Step 4: Set Environment Variables

Go to **Environment** tab (left sidebar) and add these variables:

#### Required Variables:

```env
N8N_PORT=5678
N8N_PROTOCOL=http
WEBHOOK_URL=https://YOUR-APP-NAME.onrender.com/
```

**Replace `YOUR-APP-NAME` with your actual Render.com app name!**

#### Authentication (Highly Recommended):

```env
N8N_BASIC_AUTH_ACTIVE=true
N8N_BASIC_AUTH_USER=admin
N8N_BASIC_AUTH_PASSWORD=YourSecurePassword123!
```

**⚠️ Change the password to something secure!**

#### Performance Settings:

```env
N8N_PAYLOAD_SIZE_MAX=256
EXECUTIONS_TIMEOUT=3600
EXECUTIONS_TIMEOUT_MAX=7200
NODE_OPTIONS=--max-old-space-size=2048
```

#### Community Nodes:

```env
N8N_COMMUNITY_PACKAGES_ENABLED=true
```

#### Optional - Execution Data Cleanup:

```env
EXECUTIONS_DATA_PRUNE=true
EXECUTIONS_DATA_MAX_AGE=336
```

**How to add each variable:**
1. Click **"Add Environment Variable"**
2. Enter **Key** (e.g., `N8N_PORT`)
3. Enter **Value** (e.g., `5678`)
4. Click **Save**

---

### Step 5: Deploy!

1. **Save all settings**
2. **Manual Deploy**:
   - Click **"Manual Deploy"** → **"Deploy latest commit"**
   - Or go to **"Deploy"** tab and click **"Deploy latest commit"**

3. **Watch the build process**:
   - Click **"Logs"** tab
   - Monitor build progress
   - Look for these key messages:
     ```
     ==> Building...
     ==> Dockerfile detected
     ==> Running: apk add --no-cache ffmpeg
     ==> Installing ffmpeg...
     ==> ✅ FFmpeg installed successfully!
     ==> Build complete
     ==> Starting service...
     ==> n8n is ready on port 5678
     ```

**Build time:** 5-10 minutes (first time)

---

### Step 6: Access Your n8n Instance

1. **Wait for deployment to complete**:
   - Status should show: **"Live"** (green)

2. **Access n8n**:
   - URL: `https://your-app-name.onrender.com`
   - Click the URL at top of Render dashboard

3. **Log in**:
   - If you set Basic Auth:
     - Username: `admin` (or what you set)
     - Password: Your password
   - First-time setup:
     - Create your admin account
     - Complete welcome wizard

---

### Step 7: Verify FFmpeg Installation

#### Test 1: Quick Command Test

1. In n8n, create a new workflow
2. Add **Execute Command** node
3. Set command: `ffmpeg -version`
4. Execute workflow
5. Check output - should show FFmpeg version

#### Test 2: Run Complete Test Workflow

1. Import the test workflow:
   - File location: `C:\Users\Default.DESKTOP-5CF093R\n8nworkflow\.claude\ffmpeg_test_workflow.json`

2. In n8n:
   - **Workflows** → **"+"** → **"..."** → **Import from File**
   - Upload `ffmpeg_test_workflow.json`

3. Execute the workflow:
   - Click **Execute Workflow**
   - All 7 tests should pass ✅

4. Check final node output:
   ```json
   {
     "overall_status": "✅ ALL TESTS PASSED - FFmpeg is fully functional!"
   }
   ```

---

### Step 8: Install FFmpeg Community Nodes

Now that FFmpeg is working, install community nodes:

1. **Go to Settings**:
   - Click **Settings** (left sidebar)
   - Click **Community nodes**

2. **Install MediaFX** (recommended for viral videos):
   - Click **"Install"**
   - Enter: `@dandacompany/n8n-nodes-mediafx`
   - Click **"Install"**
   - Wait for installation (~2-3 minutes)

3. **Restart service** (if needed):
   - Go to Render.com dashboard
   - Click **"Manual Deploy"** → **"Clear build cache & deploy"**
   - Or just wait - n8n should detect new node automatically

4. **Verify installation**:
   - Create new workflow
   - Search for "MediaFX" in node list
   - You should see the MediaFX node available

---

## ✅ Post-Deployment Checklist

- [ ] Deployment status shows "Live" (green)
- [ ] Can access n8n at your Render URL
- [ ] Can log in successfully
- [ ] FFmpeg version test passes
- [ ] All 7 tests in test workflow pass
- [ ] MediaFX community node installed
- [ ] Can create new workflows
- [ ] Webhooks URL is correct

---

## 🎬 Import Your Viral Video Workflows

Now you're ready to import your viral video workflows!

1. **Locate your workflows**:
   - `viral_video_RENDER_COMPATIBLE.json`
   - `viral_video_OPTIMIZED.json`
   - Any other workflows you've created

2. **Import to n8n**:
   - **Workflows** → **"+"** → **"..."** → **Import from File**
   - Select your workflow JSON file
   - Click **"Import"**

3. **Configure credentials**:
   - Set up any API keys needed
   - Google Sheets credentials
   - OpenRouter API key
   - Social media API keys

4. **Test workflows**:
   - Execute each workflow
   - Verify video processing works
   - Check outputs

---

## 🔧 Troubleshooting

### Build Fails: "Dockerfile not found"

**Solution:**
1. Verify `Dockerfile` is in repository root (not in a subfolder)
2. Check **Dockerfile Path** in Render settings: should be just `Dockerfile`
3. Check **Docker Build Context**: should be `.` (current directory)

### Build Fails: "Permission denied"

**Solution:**
Add these lines to Dockerfile (should already be there):
```dockerfile
USER root
RUN apk add --no-cache ffmpeg
USER node
```

### Service Won't Start: "Port binding failed"

**Solution:**
Ensure environment variable is set:
```env
N8N_PORT=5678
```

### Can't Access n8n: "404 Not Found"

**Solution:**
1. Check service status is "Live" (green)
2. Wait 2-3 minutes after deployment completes
3. Verify URL format: `https://your-app-name.onrender.com` (no trailing slash)
4. Check **Logs** tab for errors

### FFmpeg Still Not Found After Deployment

**Solution:**
1. Check build logs - search for "ffmpeg"
2. Should see: "Installing ffmpeg" and "✅ FFmpeg installed successfully!"
3. If not found in logs:
   - Verify Dockerfile is being used (not npm build)
   - Check **Environment** is set to `Docker`
   - Redeploy with **"Clear build cache & deploy"**

### Community Node Installation Fails

**Solution:**
1. Ensure `N8N_COMMUNITY_PACKAGES_ENABLED=true` is set
2. Check Render logs during installation
3. Try manual install via n8n UI again
4. Upgrade RAM if on free tier (may be memory issue)

### "Service Unavailable" After Deploy

**Solution:**
Free tier services spin down after 15 minutes of inactivity:
1. Wait 30-60 seconds for service to wake up
2. Refresh the page
3. Consider upgrading to paid tier for always-on service

---

## 💰 Cost Considerations

### Free Tier Limits:
- ✅ 750 hours/month compute (enough for testing)
- ⚠️ Services spin down after 15 min inactivity
- ⚠️ 512 MB RAM (may be tight for large videos)
- ⚠️ Slower build times

### When to Upgrade:
- Processing videos > 10 MB frequently
- Need always-on service (no spin-down)
- Multiple workflows running simultaneously
- Frequent community node installations

### Recommended Tier for Production:
**Starter ($7/month)** or **Standard ($25/month)**

---

## 🔒 Security Best Practices

### 1. Enable Authentication
Always set:
```env
N8N_BASIC_AUTH_ACTIVE=true
N8N_BASIC_AUTH_USER=admin
N8N_BASIC_AUTH_PASSWORD=strong_password_here
```

### 2. Use Environment Variables
Never hardcode:
- API keys
- Passwords
- Sensitive URLs

Store them in Render Environment Variables.

### 3. Regular Updates
Update n8n regularly:
1. Change Dockerfile to specific version: `FROM docker.n8n.io/n8nio/n8n:1.116.2`
2. Update version number when new releases come out
3. Redeploy

### 4. Backup Workflows
Regularly export your workflows:
- **Workflows** → **"..."** → **Export**
- Save to local machine or GitHub

---

## 📊 Monitoring Your Service

### Check Service Health:
1. **Render Dashboard** → **Your Service**
2. View tabs:
   - **Logs**: Real-time service logs
   - **Metrics**: CPU, Memory usage
   - **Events**: Deployment history

### Monitor Resource Usage:
- **Free tier**: 512 MB RAM
- Watch **Metrics** tab for memory spikes
- Upgrade if consistently near limit

### Set Up Alerts (Optional):
- Render Dashboard → Settings → Notifications
- Get emails for deployment failures
- Monitor uptime

---

## 🎯 Next Steps

✅ **Your n8n with FFmpeg is now live!**

**What to do next:**

1. ✅ Install more community nodes (if needed)
2. ✅ Import your viral video workflows
3. ✅ Set up Google Sheets integration
4. ✅ Configure social media API credentials
5. ✅ Test end-to-end video processing
6. ✅ Start creating viral content!

---

## 📚 Additional Resources

- **n8n Documentation**: https://docs.n8n.io
- **Render Documentation**: https://render.com/docs/docker
- **FFmpeg Documentation**: https://ffmpeg.org/ffmpeg.html
- **MediaFX Node**: https://github.com/dandacompany/n8n-nodes-mediafx
- **n8n Community**: https://community.n8n.io
- **This Project**: See README.md for more details

---

## 🆘 Need Help?

If you encounter issues:

1. **Check Logs First**:
   - Render Dashboard → Logs
   - Look for specific error messages

2. **Review this guide**:
   - Most issues covered in Troubleshooting section

3. **Community Support**:
   - n8n Community Forum
   - Render Community Forum

---

**You're all set! Ready to create amazing viral video content with n8n + FFmpeg!** 🎬🚀
