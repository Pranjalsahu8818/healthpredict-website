# 🚂 Railway Deployment Guide - Step by Step

## 🎯 Deploy Your HealthPredict Website in 10 Minutes!

Railway is the **easiest and fastest** way to deploy your website from localhost to production.

---

## ✅ What You'll Get

After deployment on Railway:
- 🌍 **Worldwide Access** - `https://healthpredict.up.railway.app`
- 🔒 **Automatic HTTPS** - SSL certificate included
- 🗄️ **PostgreSQL Database** - Managed and backed up
- 🔄 **Auto-Deploy** - Push to GitHub = Auto-update
- 📊 **Monitoring** - Built-in dashboard
- 💰 **$5 Free Credit** - Every month

---

## 📋 Prerequisites (5 minutes)

### 1. GitHub Account
- Go to [github.com](https://github.com)
- Sign up if you don't have an account
- Verify your email

### 2. Railway Account
- Go to [railway.app](https://railway.app)
- Click "Login with GitHub"
- Authorize Railway to access GitHub

### 3. Gmail App Password (for emails)
1. Go to [Google Account Security](https://myaccount.google.com/security)
2. Enable "2-Step Verification"
3. Go to "App passwords"
4. Select "Mail" and "Other (Custom name)"
5. Name it "HealthPredict"
6. Click "Generate"
7. **Copy the 16-character password** (you'll need this)

---

## 🚀 Step-by-Step Deployment

### Step 1: Push Your Code to GitHub (5 minutes)

Open PowerShell in your project folder:

```powershell
# Navigate to your project
cd C:\Users\DELL\OneDrive\Desktop\ddd

# Initialize Git (if not already done)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit - Ready for Railway deployment"

# Create repository on GitHub (do this in browser first)
# Then add remote and push:
git remote add origin https://github.com/YOUR_USERNAME/healthpredict.git
git branch -M main
git push -u origin main
```

**✅ Checkpoint**: Your code is now on GitHub!

---

### Step 2: Create New Project on Railway (2 minutes)

1. **Go to [railway.app](https://railway.app)**

2. **Click "New Project"**

3. **Select "Deploy from GitHub repo"**

4. **Choose your repository**:
   - Select "healthpredict"
   - Railway will scan your repository

5. **Railway Auto-Detects**:
   - ✅ Backend (FastAPI) in `/backend` folder
   - ✅ Frontend (Next.js) in `/frontend` folder
   - Creates 2 services automatically

**✅ Checkpoint**: Railway has created your project!

---

### Step 3: Add PostgreSQL Database (1 minute)

1. **In your Railway project, click "New"**

2. **Select "Database"**

3. **Choose "Add PostgreSQL"**

4. **Railway automatically**:
   - Creates database
   - Generates connection string
   - Links to your backend service

**✅ Checkpoint**: Database is ready!

---

### Step 4: Configure Backend Environment Variables (3 minutes)

1. **Click on your "backend" service**

2. **Go to "Variables" tab**

3. **Add these variables**:

```env
# Database (Auto-filled by Railway)
DATABASE_URL
→ Already connected from PostgreSQL service

# Security
SECRET_KEY
→ Click "Generate" or paste: your-secret-key-here

# Email Configuration
SMTP_SERVER
→ smtp.gmail.com

SMTP_PORT
→ 587

SMTP_USERNAME
→ your-email@gmail.com

SMTP_PASSWORD
→ Paste the 16-character Gmail app password you generated

# Environment
ENVIRONMENT
→ production
```

**How to add variables**:
- Click "+ New Variable"
- Enter name (e.g., `SECRET_KEY`)
- Enter value
- Click "Add"

**✅ Checkpoint**: Backend variables configured!

---

### Step 5: Configure Frontend Environment Variables (1 minute)

1. **Click on your "frontend" service**

2. **Go to "Variables" tab**

3. **Add this variable**:

```env
NEXT_PUBLIC_API_URL
→ Copy from backend service URL
→ Example: https://healthpredict-api-production.up.railway.app
```

**To get backend URL**:
- Click on backend service
- Go to "Settings" tab
- Copy the "Public Domain" URL
- Paste it as `NEXT_PUBLIC_API_URL` in frontend

**✅ Checkpoint**: Frontend variables configured!

---

### Step 6: Deploy! (Automatic)

Railway automatically deploys when you:
- Push code to GitHub
- Change environment variables
- First time setup

**Watch the deployment**:
1. Click on "Deployments" tab
2. See real-time logs
3. Wait 5-10 minutes for first deployment

**Deployment stages**:
- 📦 Building backend... (2-3 min)
- 📦 Building frontend... (3-5 min)
- 🚀 Starting services... (1-2 min)
- ✅ Deployment successful!

**✅ Checkpoint**: Your website is deploying!

---

### Step 7: Get Your Live URLs (1 minute)

After deployment completes:

1. **Backend URL**:
   - Click on backend service
   - Go to "Settings" → "Domains"
   - Copy URL: `https://healthpredict-api-production.up.railway.app`

2. **Frontend URL**:
   - Click on frontend service
   - Go to "Settings" → "Domains"
   - Copy URL: `https://healthpredict-production.up.railway.app`

3. **Open your website**:
   - Click the frontend URL
   - Your website is LIVE! 🎉

**✅ Checkpoint**: Your website is accessible worldwide!

---

## 🧪 Test Your Deployment

### 1. Test Backend API
Open: `https://your-backend-url.up.railway.app/health`

Should see:
```json
{
  "status": "healthy",
  "message": "API is running"
}
```

### 2. Test API Documentation
Open: `https://your-backend-url.up.railway.app/docs`

Should see: Interactive API documentation

### 3. Test Frontend
Open: `https://your-frontend-url.up.railway.app`

Should see: Your HealthPredict homepage

### 4. Test Features
- ✅ Register a new user
- ✅ Login
- ✅ Make a prediction
- ✅ Download PDF report
- ✅ Check email notifications

---

## 🔧 Update Backend CORS (Important!)

Your backend needs to allow requests from your Railway frontend URL.

1. **Edit `backend/main.py`**:

```python
# CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:3000",  # Keep for local development
        "https://healthpredict-production.up.railway.app",  # Your Railway frontend URL
        "https://*.up.railway.app",  # Allow all Railway subdomains
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
    expose_headers=["*"],
)
```

2. **Commit and push**:

```bash
git add backend/main.py
git commit -m "Update CORS for Railway deployment"
git push
```

3. **Railway auto-deploys** the update!

---

## 💰 Railway Pricing

### Free Tier:
- **$5 credit per month**
- **500 hours of usage**
- Perfect for development and testing

### Usage Calculation:
- Backend: ~$0.01/hour when active
- Frontend: ~$0.01/hour when active
- Database: ~$0.01/hour
- **Total**: ~$0.03/hour = ~$22/month for 24/7

### With $5 credit:
- **~166 hours free** per month
- **~7 days of 24/7 operation**
- Perfect for testing and low-traffic sites

### Hobby Plan ($5/month):
- **$5 credit + $5 payment** = $10 total
- **~333 hours** per month
- **~14 days of 24/7 operation**

### Pro Plan ($20/month):
- **Unlimited usage**
- **Priority support**
- **Better performance**

---

## 🔄 Auto-Deploy Setup

Railway automatically deploys when you push to GitHub!

### How it works:
1. You make changes locally
2. Commit and push to GitHub
3. Railway detects the push
4. Automatically builds and deploys
5. Your website updates in 5-10 minutes

### Example workflow:
```bash
# Make changes to your code
code backend/main.py

# Commit changes
git add .
git commit -m "Added new feature"

# Push to GitHub
git push

# Railway auto-deploys! 🚀
```

---

## 📊 Monitoring Your Website

### Railway Dashboard:

1. **Deployments**:
   - See deployment history
   - View logs
   - Check status

2. **Metrics**:
   - CPU usage
   - Memory usage
   - Network traffic
   - Request count

3. **Logs**:
   - Real-time application logs
   - Error tracking
   - Debug information

### Access Logs:
1. Go to your service
2. Click "Deployments"
3. Click on latest deployment
4. View real-time logs

---

## 🆘 Troubleshooting

### Issue 1: "Deployment Failed"

**Solution**:
1. Check deployment logs
2. Look for error messages
3. Common issues:
   - Missing environment variables
   - Syntax errors in code
   - Missing dependencies

### Issue 2: "Backend not connecting to database"

**Solution**:
1. Check `DATABASE_URL` variable
2. Ensure PostgreSQL service is running
3. Restart backend service

### Issue 3: "Frontend can't reach backend"

**Solution**:
1. Check `NEXT_PUBLIC_API_URL` in frontend
2. Update CORS in backend
3. Verify backend is running

### Issue 4: "Email not sending"

**Solution**:
1. Verify Gmail app password (not regular password)
2. Check SMTP variables are correct
3. Ensure 2-Step Verification is enabled

### Issue 5: "Website is slow"

**Solution**:
1. Check Railway metrics
2. Consider upgrading plan
3. Optimize database queries
4. Add caching

---

## 🎨 Custom Domain (Optional)

### Add Your Own Domain:

1. **Buy a domain** (e.g., healthpredict.com)
   - Namecheap: ~$10/year
   - GoDaddy: ~$12/year

2. **In Railway**:
   - Go to frontend service
   - Settings → Domains
   - Click "Add Domain"
   - Enter your domain

3. **Update DNS**:
   - Add CNAME record in your domain registrar:
     - Name: `www`
     - Value: `your-app.up.railway.app`
   - Add A record:
     - Name: `@`
     - Value: Railway IP (provided)

4. **SSL Certificate**:
   - Railway automatically generates
   - Takes 5-10 minutes
   - HTTPS enabled automatically

---

## 📈 Scaling on Railway

### Horizontal Scaling:
Railway doesn't support multiple instances on free tier, but you can:

1. **Upgrade to Pro** ($20/mo)
2. **Use Railway's auto-scaling**
3. **Or move to DigitalOcean** when you need more scale

### Vertical Scaling:
- Railway automatically allocates resources
- Scales based on usage
- No manual configuration needed

### When to Scale:
- **500+ daily users**: Consider Pro plan
- **2,000+ daily users**: Consider DigitalOcean
- **10,000+ daily users**: Consider AWS

---

## ✅ Post-Deployment Checklist

After deployment:
- [ ] Backend health check works
- [ ] Frontend loads correctly
- [ ] User registration works
- [ ] Login works
- [ ] Disease prediction works
- [ ] PDF download works
- [ ] Email notifications work
- [ ] Admin dashboard accessible
- [ ] All pages responsive on mobile
- [ ] HTTPS enabled
- [ ] Custom domain added (optional)

---

## 🎉 Success!

Your HealthPredict website is now:
- ✅ **Live worldwide** at your Railway URL
- ✅ **Accessible 24/7** with 99% uptime
- ✅ **Secured with HTTPS** automatic SSL
- ✅ **Auto-deploying** from GitHub
- ✅ **Monitored** with Railway dashboard
- ✅ **Backed up** automatic database backups

---

## 📞 Quick Reference

### URLs:
- **Frontend**: `https://healthpredict-production.up.railway.app`
- **Backend**: `https://healthpredict-api-production.up.railway.app`
- **API Docs**: `https://healthpredict-api-production.up.railway.app/docs`

### Commands:
```bash
# Deploy updates
git add .
git commit -m "Update message"
git push

# View logs
# Go to Railway dashboard → Deployments → View logs

# Restart service
# Go to Railway dashboard → Service → Settings → Restart
```

### Support:
- **Railway Docs**: [docs.railway.app](https://docs.railway.app)
- **Railway Discord**: [discord.gg/railway](https://discord.gg/railway)
- **Railway Status**: [status.railway.app](https://status.railway.app)

---

## 🚀 Next Steps

### Immediate:
1. ✅ Test all features
2. ✅ Share URL with friends
3. ✅ Gather feedback

### This Week:
1. ✅ Monitor performance
2. ✅ Fix any issues
3. ✅ Add more features

### This Month:
1. ✅ Market your website
2. ✅ Grow user base
3. ✅ Consider custom domain

### Future:
1. ✅ Scale to DigitalOcean if needed
2. ✅ Add advanced features
3. ✅ Build your business

---

## 💪 You Did It!

**Your HealthPredict website is now serving users worldwide!** 🌍🏥

**From localhost to production in 10 minutes!** ⚡

**Start sharing your URL and help people predict diseases!** 🎉

---

**Need help? Check Railway docs or ask in their Discord!** 😊
