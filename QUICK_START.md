# Quick Start Checklist

## 🚀 Deploy n8n with FFmpeg in 30 Minutes

Follow these steps in order. Check off each one as you complete it.

---

## Phase 1: GitHub Setup (5 minutes)

- [ ] **Create GitHub Account** (if you don't have one)
  - Go to https://github.com
  - Sign up for free account

- [ ] **Create New Repository**
  - Click **"+"** → **"New repository"**
  - Name: `n8n-render-ffmpeg`
  - Visibility: Public or Private
  - ✅ Check "Add a README file"
  - Click **"Create repository"**

- [ ] **Upload Files**
  - Click **"Add file"** → **"Upload files"**
  - Drag these files from `C:\Users\Default.DESKTOP-5CF093R\n8nworkflow\.claude\n8n-render-ffmpeg\`:
    - `Dockerfile`
    - `.dockerignore`
    - `.gitignore`
    - `README.md`
  - Click **"Commit changes"**

---

## Phase 2: Render.com Setup (5 minutes)

- [ ] **Log in to Render.com**
  - Go to https://render.com
  - Sign in (or sign up if new)

- [ ] **Choose Deployment Method**

  **Option A - Update Existing Service:**
  - [ ] Go to Dashboard → Click your n8n service
  - [ ] Go to **Settings** → **Build & Deploy**

  **Option B - Create New Service:**
  - [ ] Click **"New +"** → **"Web Service"**
  - [ ] Choose "Build and deploy from Git repository"

- [ ] **Connect GitHub Repository**
  - [ ] Click **"Connect account"** (authorize Render)
  - [ ] Select repository: `n8n-render-ffmpeg`
  - [ ] Click **"Connect"**

---

## Phase 3: Configure Service (5 minutes)

### Build Settings

- [ ] **Name**: `n8n-ffmpeg` (or keep existing)
- [ ] **Region**: Choose closest to you
- [ ] **Branch**: `main`
- [ ] **Environment**: Docker
- [ ] **Dockerfile Path**: `Dockerfile`
- [ ] **Docker Context**: `.`
- [ ] **Plan**: Free (start here)

### Environment Variables

Add these in **Environment** tab:

#### Basic Config:
- [ ] `N8N_PORT` = `5678`
- [ ] `N8N_PROTOCOL` = `http`
- [ ] `WEBHOOK_URL` = `https://YOUR-APP-NAME.onrender.com/` *(⚠️ Replace YOUR-APP-NAME!)*

#### Authentication:
- [ ] `N8N_BASIC_AUTH_ACTIVE` = `true`
- [ ] `N8N_BASIC_AUTH_USER` = `admin`
- [ ] `N8N_BASIC_AUTH_PASSWORD` = `YourSecurePassword` *(⚠️ Change this!)*

#### Performance:
- [ ] `N8N_PAYLOAD_SIZE_MAX` = `256`
- [ ] `EXECUTIONS_TIMEOUT` = `3600`
- [ ] `NODE_OPTIONS` = `--max-old-space-size=2048`

#### Community Nodes:
- [ ] `N8N_COMMUNITY_PACKAGES_ENABLED` = `true`

---

## Phase 4: Deploy (10 minutes)

- [ ] **Click "Manual Deploy"** → **"Deploy latest commit"**
- [ ] **Monitor build logs** (Logs tab)
  - Wait for: "Installing ffmpeg"
  - Wait for: "✅ FFmpeg installed successfully!"
  - Wait for: "Service is live"
- [ ] **Status shows "Live"** (green indicator)

---

## Phase 5: Verify Installation (5 minutes)

- [ ] **Access n8n**
  - [ ] Click your service URL: `https://your-app-name.onrender.com`
  - [ ] Log in with credentials you set

- [ ] **Quick FFmpeg Test**
  - [ ] Create new workflow
  - [ ] Add **Execute Command** node
  - [ ] Command: `ffmpeg -version`
  - [ ] Execute workflow
  - [ ] ✅ Should show FFmpeg version info

- [ ] **Run Complete Test Workflow** (optional but recommended)
  - [ ] Import: `ffmpeg_test_workflow.json`
  - [ ] Execute workflow
  - [ ] ✅ All 7 tests should pass

---

## Phase 6: Install Community Nodes (3 minutes)

- [ ] **Go to Settings** → **Community nodes**
- [ ] **Click "Install"**
- [ ] **Enter**: `@dandacompany/n8n-nodes-mediafx`
- [ ] **Wait for installation** (2-3 minutes)
- [ ] **Verify**: Search for "MediaFX" in node list

---

## Phase 7: Import Your Workflows (2 minutes)

- [ ] **Import viral video workflows**
  - [ ] Click **Workflows** → **"+"** → **"..."** → **Import from File**
  - [ ] Select: `viral_video_RENDER_COMPATIBLE.json`
  - [ ] Click **"Import"**

- [ ] **Configure credentials**
  - [ ] Set up Google Sheets API
  - [ ] Set up OpenRouter API key
  - [ ] Set up any social media APIs

---

## ✅ Final Checklist

Verify everything works:

- [ ] ✅ Service status: "Live"
- [ ] ✅ Can access n8n
- [ ] ✅ Can log in
- [ ] ✅ FFmpeg test passes
- [ ] ✅ MediaFX node installed
- [ ] ✅ Workflows imported
- [ ] ✅ Ready to create viral videos!

---

## 🎉 You're Done!

**Total Time:** ~30 minutes

**What you now have:**
- ✅ n8n running on Render.com
- ✅ FFmpeg fully installed and working
- ✅ MediaFX community node ready
- ✅ Free tier deployment
- ✅ Ready for viral video automation!

---

## 📝 Important URLs to Save

Write these down:

- **n8n URL**: `https://your-app-name.onrender.com`
- **Username**: `admin` (or what you set)
- **Password**: `[your password]`
- **GitHub Repo**: `https://github.com/YOUR_USERNAME/n8n-render-ffmpeg`
- **Render Dashboard**: `https://dashboard.render.com`

---

## 🆘 If Something Goes Wrong

**Check this file first:**
- `DEPLOYMENT_GUIDE.md` - Complete troubleshooting section

**Common issues:**
1. **Can't access n8n** → Wait 2-3 minutes, service may still be starting
2. **FFmpeg not found** → Check build logs, verify Dockerfile uploaded
3. **Login fails** → Check environment variables are set correctly
4. **Service keeps sleeping** → Free tier sleeps after 15 min, upgrade to paid tier

---

## 📚 Next Steps

After completing this checklist:

1. ✅ Test video processing with sample files
2. ✅ Create your first viral video workflow
3. ✅ Set up scheduled workflows
4. ✅ Monitor usage and performance
5. ✅ Upgrade plan if needed

---

**Ready to create viral content!** 🎬🚀
