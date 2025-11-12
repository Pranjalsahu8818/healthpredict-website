# ⚡ Quick 5-Minute Deployment Guide

## 🚀 Fastest Way to Deploy (Railway)

### Step 1: Push to GitHub (2 minutes)

```bash
# Initialize git if not already done
git init
git add .
git commit -m "Initial commit - Ready for deployment"

# Create GitHub repository and push
git remote add origin https://github.com/YOUR_USERNAME/healthpredict.git
git branch -M main
git push -u origin main
```

### Step 2: Deploy on Railway (3 minutes)

1. **Go to [railway.app](https://railway.app)**
2. **Click "Login with GitHub"**
3. **Click "New Project"**
4. **Select "Deploy from GitHub repo"**
5. **Choose your `healthpredict` repository**
6. **Railway auto-detects:**
   - ✅ Frontend (Next.js)
   - ✅ Backend (FastAPI)
7. **Add PostgreSQL Database:**
   - Click "New" → "Database" → "Add PostgreSQL"
   - Railway automatically connects it
8. **Set Environment Variables:**
   
   **For Backend Service:**
   - `SECRET_KEY`: Click "Generate" or use: `your-secret-key-here`
   - `SMTP_SERVER`: `smtp.gmail.com`
   - `SMTP_PORT`: `587`
   - `SMTP_USERNAME`: `your-email@gmail.com`
   - `SMTP_PASSWORD`: `your-gmail-app-password`
   
   **For Frontend Service:**
   - `NEXT_PUBLIC_API_URL`: Copy backend URL from Railway (e.g., `https://healthpredict-api.up.railway.app`)

9. **Click "Deploy"**
10. **Wait 5-10 minutes** ⏳

### Step 3: Done! 🎉

Your website is now live at:
- **Frontend**: `https://healthpredict.up.railway.app`
- **Backend API**: `https://healthpredict-api.up.railway.app`

---

## 🌟 Alternative: Vercel + Render (Free Tier)

### A. Deploy Backend to Render (5 minutes)

1. **Go to [render.com](https://render.com)**
2. **Sign up with GitHub**
3. **Click "New +" → "Web Service"**
4. **Connect your repository**
5. **Configure:**
   - Root Directory: `backend`
   - Environment: `Python 3`
   - Build Command: `pip install -r requirements.txt`
   - Start Command: `uvicorn main:app --host 0.0.0.0 --port $PORT`
6. **Add PostgreSQL:**
   - Click "New +" → "PostgreSQL"
   - Name: `healthpredict-db`
   - Copy connection string
7. **Add Environment Variables:**
   - `DATABASE_URL`: Paste PostgreSQL connection string
   - `SECRET_KEY`: Generate secure key
   - `SMTP_SERVER`: `smtp.gmail.com`
   - `SMTP_PORT`: `587`
   - `SMTP_USERNAME`: Your email
   - `SMTP_PASSWORD`: Your app password
8. **Click "Create Web Service"**
9. **Copy your API URL**: `https://healthpredict-api.onrender.com`

### B. Deploy Frontend to Vercel (3 minutes)

1. **Go to [vercel.com](https://vercel.com)**
2. **Sign up with GitHub**
3. **Click "Add New" → "Project"**
4. **Import your repository**
5. **Configure:**
   - Root Directory: `frontend`
   - Framework: Next.js (auto-detected)
6. **Add Environment Variable:**
   - `NEXT_PUBLIC_API_URL`: `https://healthpredict-api.onrender.com`
7. **Click "Deploy"**
8. **Done!** Your site is live at: `https://healthpredict.vercel.app`

---

## 📧 Gmail App Password Setup

To send emails, you need a Gmail App Password:

1. Go to [Google Account Security](https://myaccount.google.com/security)
2. Enable "2-Step Verification" if not already enabled
3. Go to "App passwords"
4. Select "Mail" and "Other (Custom name)"
5. Name it "HealthPredict"
6. Click "Generate"
7. Copy the 16-character password
8. Use this as `SMTP_PASSWORD` in environment variables

---

## ✅ Post-Deployment Checklist

After deployment:
- [ ] Test login/register
- [ ] Test disease prediction
- [ ] Test PDF report download
- [ ] Test email sending
- [ ] Check all pages load correctly
- [ ] Test on mobile device
- [ ] Verify database connection
- [ ] Check API endpoints

---

## 🔧 Update Backend CORS for Production

Update `backend/main.py`:

```python
# CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:3000",
        "https://healthpredict.vercel.app",  # Add your Vercel domain
        "https://healthpredict.up.railway.app",  # Add your Railway domain
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
    expose_headers=["*"],
)
```

Then redeploy backend.

---

## 💰 Cost

### Railway
- **Free Tier**: $5 credit/month
- **Hobby Plan**: $5/month
- Good for: 500 hours/month

### Vercel + Render
- **Both have free tiers**
- Render free tier: 750 hours/month
- Vercel: Unlimited for personal projects
- **Total Cost**: $0/month (free tier)

---

## 🆘 Common Issues

### Issue 1: "Failed to fetch" error
**Solution**: Update `NEXT_PUBLIC_API_URL` in frontend with correct backend URL

### Issue 2: Database connection error
**Solution**: Check `DATABASE_URL` format and ensure database is running

### Issue 3: CORS error
**Solution**: Add your frontend domain to backend CORS settings

### Issue 4: Email not sending
**Solution**: Use Gmail App Password, not regular password

---

## 📱 Custom Domain (Optional)

### Add Custom Domain to Vercel
1. Go to Project Settings → Domains
2. Add your domain (e.g., `healthpredict.com`)
3. Update DNS records as instructed
4. SSL certificate auto-configured ✅

### Add Custom Domain to Railway/Render
1. Go to Service Settings → Custom Domain
2. Add your domain
3. Update DNS CNAME record
4. SSL certificate auto-configured ✅

---

## 🎯 You're Live!

Your HealthPredict website is now:
- ✅ Accessible worldwide
- ✅ HTTPS secured
- ✅ Auto-scaling
- ✅ Backed up
- ✅ Production-ready

**Share your link and start helping people predict diseases!** 🏥🎉

---

## 📞 Need Help?

- Railway Support: [railway.app/help](https://railway.app/help)
- Vercel Support: [vercel.com/support](https://vercel.com/support)
- Render Support: [render.com/docs](https://render.com/docs)

**Deployment Time**: 5-10 minutes ⚡
**Cost**: $0-10/month 💰
**Difficulty**: Easy 😊
