# 🚀 HealthPredict Deployment Guide

## Overview

Your HealthPredict application consists of:
- **Frontend**: Next.js (React) application
- **Backend**: FastAPI (Python) application
- **Database**: PostgreSQL

## Deployment Options

### Option 1: Vercel (Frontend) + Render (Backend) - **RECOMMENDED** ⭐
**Best for**: Easy deployment, free tier available, automatic HTTPS

### Option 2: Railway - **EASIEST** 🚂
**Best for**: Beginners, one-click deployment, handles everything

### Option 3: AWS/DigitalOcean - **MOST CONTROL** 💪
**Best for**: Production, custom requirements, scalability

### Option 4: Docker + Any Cloud Provider 🐳
**Best for**: Consistent deployments, easy scaling

---

## 🌟 Option 1: Vercel + Render (RECOMMENDED)

### A. Deploy Backend to Render

#### Step 1: Prepare Backend for Deployment

1. **Create `render.yaml` in backend folder:**

```yaml
services:
  - type: web
    name: healthpredict-api
    env: python
    buildCommand: pip install -r requirements.txt
    startCommand: uvicorn main:app --host 0.0.0.0 --port $PORT
    envVars:
      - key: PYTHON_VERSION
        value: 3.11.0
      - key: DATABASE_URL
        sync: false
      - key: SECRET_KEY
        generateValue: true
      - key: SMTP_SERVER
        sync: false
      - key: SMTP_PORT
        value: 587
      - key: SMTP_USERNAME
        sync: false
      - key: SMTP_PASSWORD
        sync: false
```

2. **Update `requirements.txt` to include production dependencies:**

```txt
# Add these if not already present
gunicorn==21.2.0
psycopg2-binary==2.9.9
```

3. **Create `Procfile` in backend folder:**

```
web: uvicorn main:app --host 0.0.0.0 --port $PORT
```

#### Step 2: Deploy to Render

1. Go to [render.com](https://render.com)
2. Sign up/Login with GitHub
3. Click "New +" → "Web Service"
4. Connect your GitHub repository
5. Select the `backend` folder
6. Configure:
   - **Name**: `healthpredict-api`
   - **Environment**: `Python 3`
   - **Build Command**: `pip install -r requirements.txt`
   - **Start Command**: `uvicorn main:app --host 0.0.0.0 --port $PORT`
7. Add Environment Variables:
   - `DATABASE_URL`: (Get from Render PostgreSQL)
   - `SECRET_KEY`: (Generate a secure key)
   - `SMTP_SERVER`: `smtp.gmail.com`
   - `SMTP_PORT`: `587`
   - `SMTP_USERNAME`: Your email
   - `SMTP_PASSWORD`: Your app password
8. Click "Create Web Service"
9. Wait for deployment (5-10 minutes)
10. Copy your API URL: `https://healthpredict-api.onrender.com`

#### Step 3: Create PostgreSQL Database on Render

1. In Render Dashboard, click "New +" → "PostgreSQL"
2. Name: `healthpredict-db`
3. Click "Create Database"
4. Copy the "Internal Database URL"
5. Add it to your Web Service environment variables as `DATABASE_URL`

### B. Deploy Frontend to Vercel

#### Step 1: Prepare Frontend

1. **Update `frontend/.env.local`:**

```env
NEXT_PUBLIC_API_URL=https://healthpredict-api.onrender.com
```

2. **Create `vercel.json` in frontend folder:**

```json
{
  "buildCommand": "npm run build",
  "outputDirectory": ".next",
  "framework": "nextjs",
  "rewrites": [
    {
      "source": "/api/:path*",
      "destination": "https://healthpredict-api.onrender.com/:path*"
    }
  ]
}
```

#### Step 2: Deploy to Vercel

1. Go to [vercel.com](https://vercel.com)
2. Sign up/Login with GitHub
3. Click "Add New" → "Project"
4. Import your GitHub repository
5. Select the `frontend` folder as root directory
6. Configure:
   - **Framework Preset**: Next.js
   - **Root Directory**: `frontend`
   - **Build Command**: `npm run build`
   - **Output Directory**: `.next`
7. Add Environment Variable:
   - `NEXT_PUBLIC_API_URL`: `https://healthpredict-api.onrender.com`
8. Click "Deploy"
9. Wait for deployment (3-5 minutes)
10. Your site is live! 🎉

---

## 🚂 Option 2: Railway (EASIEST)

### Deploy Everything to Railway

#### Step 1: Prepare Your Project

1. **Create `railway.json` in root:**

```json
{
  "build": {
    "builder": "NIXPACKS"
  },
  "deploy": {
    "numReplicas": 1,
    "restartPolicyType": "ON_FAILURE",
    "restartPolicyMaxRetries": 10
  }
}
```

2. **Create `Procfile` in backend:**

```
web: uvicorn main:app --host 0.0.0.0 --port $PORT
```

3. **Create `package.json` script in frontend:**

```json
{
  "scripts": {
    "start": "next start -p $PORT"
  }
}
```

#### Step 2: Deploy to Railway

1. Go to [railway.app](https://railway.app)
2. Sign up with GitHub
3. Click "New Project" → "Deploy from GitHub repo"
4. Select your repository
5. Railway will auto-detect and deploy both frontend and backend
6. Add PostgreSQL:
   - Click "New" → "Database" → "Add PostgreSQL"
   - Railway automatically connects it
7. Set environment variables in each service
8. Done! Railway provides URLs for both services

**Railway Advantages:**
- ✅ Automatic HTTPS
- ✅ Auto-detects tech stack
- ✅ Built-in PostgreSQL
- ✅ $5 free credit monthly
- ✅ Easy scaling

---

## 💪 Option 3: AWS/DigitalOcean (Production)

### A. DigitalOcean App Platform

#### Step 1: Prepare for Deployment

1. **Create `app.yaml` in root:**

```yaml
name: healthpredict
services:
  - name: api
    github:
      repo: your-username/healthpredict
      branch: main
      deploy_on_push: true
    source_dir: /backend
    environment_slug: python
    run_command: uvicorn main:app --host 0.0.0.0 --port 8080
    http_port: 8080
    instance_count: 1
    instance_size_slug: basic-xxs
    envs:
      - key: DATABASE_URL
        scope: RUN_TIME
        value: ${db.DATABASE_URL}
      - key: SECRET_KEY
        scope: RUN_TIME
        type: SECRET
        
  - name: web
    github:
      repo: your-username/healthpredict
      branch: main
      deploy_on_push: true
    source_dir: /frontend
    environment_slug: node-js
    build_command: npm install && npm run build
    run_command: npm start
    http_port: 3000
    instance_count: 1
    instance_size_slug: basic-xxs
    envs:
      - key: NEXT_PUBLIC_API_URL
        scope: RUN_AND_BUILD_TIME
        value: ${api.PUBLIC_URL}

databases:
  - name: db
    engine: PG
    production: true
    cluster_name: healthpredict-db
```

#### Step 2: Deploy

1. Go to [digitalocean.com](https://digitalocean.com)
2. Create account (get $200 credit for 60 days)
3. Go to "Apps" → "Create App"
4. Connect GitHub repository
5. DigitalOcean auto-detects configuration
6. Review and deploy
7. Add PostgreSQL database
8. Configure environment variables
9. Deploy!

**Cost**: ~$12-25/month for basic setup

---

## 🐳 Option 4: Docker Deployment

### Step 1: Create Docker Files

#### Backend Dockerfile

Create `backend/Dockerfile`:

```dockerfile
FROM python:3.11-slim

WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application
COPY . .

# Expose port
EXPOSE 8000

# Run application
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
```

#### Frontend Dockerfile

Create `frontend/Dockerfile`:

```dockerfile
FROM node:18-alpine

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm ci

# Copy application
COPY . .

# Build application
RUN npm run build

# Expose port
EXPOSE 3000

# Run application
CMD ["npm", "start"]
```

#### Docker Compose

Create `docker-compose.yml` in root:

```yaml
version: '3.8'

services:
  db:
    image: postgres:15
    environment:
      POSTGRES_DB: healthpredict
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: ${DB_PASSWORD}
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"

  backend:
    build: ./backend
    ports:
      - "8000:8000"
    environment:
      DATABASE_URL: postgresql://postgres:${DB_PASSWORD}@db:5432/healthpredict
      SECRET_KEY: ${SECRET_KEY}
    depends_on:
      - db

  frontend:
    build: ./frontend
    ports:
      - "3000:3000"
    environment:
      NEXT_PUBLIC_API_URL: http://backend:8000
    depends_on:
      - backend

volumes:
  postgres_data:
```

### Step 2: Deploy with Docker

```bash
# Build and run
docker-compose up -d

# View logs
docker-compose logs -f

# Stop
docker-compose down
```

**Deploy to any cloud:**
- AWS ECS
- Google Cloud Run
- Azure Container Instances
- DigitalOcean Droplet

---

## 📋 Pre-Deployment Checklist

### Backend Checklist
- [ ] Update `DATABASE_URL` for production database
- [ ] Set strong `SECRET_KEY` (use: `openssl rand -hex 32`)
- [ ] Configure SMTP settings for email
- [ ] Update CORS settings for production domain
- [ ] Set `DEBUG=False` or remove debug mode
- [ ] Add production domain to allowed hosts
- [ ] Test all API endpoints
- [ ] Set up database migrations
- [ ] Configure file upload limits
- [ ] Set up logging

### Frontend Checklist
- [ ] Update `NEXT_PUBLIC_API_URL` to production API
- [ ] Remove console.logs
- [ ] Optimize images
- [ ] Test on different devices
- [ ] Check SEO meta tags
- [ ] Set up analytics (Google Analytics)
- [ ] Configure error tracking (Sentry)
- [ ] Test all pages and features
- [ ] Check mobile responsiveness
- [ ] Verify all links work

### Database Checklist
- [ ] Backup strategy in place
- [ ] Connection pooling configured
- [ ] Indexes created for performance
- [ ] Regular maintenance scheduled
- [ ] Monitoring set up

### Security Checklist
- [ ] HTTPS enabled (SSL certificate)
- [ ] Environment variables secured
- [ ] API rate limiting configured
- [ ] Input validation on all forms
- [ ] SQL injection prevention
- [ ] XSS protection enabled
- [ ] CSRF tokens implemented
- [ ] Secure password hashing
- [ ] Regular security updates

---

## 🔧 Environment Variables

### Backend (.env)
```env
# Database
DATABASE_URL=postgresql://user:password@host:5432/dbname

# Security
SECRET_KEY=your-super-secret-key-here

# Email (Gmail)
SMTP_SERVER=smtp.gmail.com
SMTP_PORT=587
SMTP_USERNAME=your-email@gmail.com
SMTP_PASSWORD=your-app-password

# Optional
DEBUG=False
ALLOWED_HOSTS=your-domain.com
```

### Frontend (.env.local)
```env
NEXT_PUBLIC_API_URL=https://your-api-domain.com
```

---

## 📊 Cost Comparison

| Platform | Free Tier | Paid Plan | Best For |
|----------|-----------|-----------|----------|
| **Vercel + Render** | ✅ Yes | $7-20/mo | Small projects |
| **Railway** | $5 credit | $10-30/mo | Quick deployment |
| **DigitalOcean** | ❌ No | $12-25/mo | Production apps |
| **AWS** | 12 months | $20-50/mo | Enterprise |
| **Heroku** | ❌ No | $7-25/mo | Simple apps |

---

## 🚀 Quick Start Deployment (5 Minutes)

### Using Railway (Fastest)

1. **Push code to GitHub**
```bash
git add .
git commit -m "Ready for deployment"
git push origin main
```

2. **Deploy on Railway**
- Go to railway.app
- Click "New Project" → "Deploy from GitHub"
- Select repository
- Add PostgreSQL database
- Set environment variables
- Deploy! ✅

3. **Update Frontend URL**
- Copy backend URL from Railway
- Update `NEXT_PUBLIC_API_URL` in frontend
- Redeploy frontend

**Done! Your site is live in 5 minutes!** 🎉

---

## 📞 Support & Monitoring

### Monitoring Tools
- **Uptime**: UptimeRobot (free)
- **Errors**: Sentry (free tier)
- **Analytics**: Google Analytics (free)
- **Logs**: Papertrail, Logtail

### Backup Strategy
- Daily database backups
- Store in S3 or similar
- Test restore process monthly

---

## 🎯 Recommended Deployment Path

**For Beginners:**
1. Start with **Railway** (easiest, all-in-one)
2. Move to **Vercel + Render** when you need more control
3. Scale to **AWS/DigitalOcean** for production

**For Production:**
- Use **DigitalOcean** or **AWS**
- Set up CI/CD with GitHub Actions
- Implement monitoring and alerts
- Regular backups and disaster recovery

---

## 📝 Post-Deployment

After deployment:
1. ✅ Test all features on live site
2. ✅ Set up monitoring and alerts
3. ✅ Configure automatic backups
4. ✅ Add custom domain
5. ✅ Set up SSL certificate (usually automatic)
6. ✅ Configure CDN for static assets
7. ✅ Set up error tracking
8. ✅ Monitor performance
9. ✅ Plan scaling strategy
10. ✅ Document deployment process

---

## 🆘 Troubleshooting

### Common Issues

**1. Database Connection Error**
- Check `DATABASE_URL` format
- Verify database is running
- Check firewall rules

**2. CORS Error**
- Add frontend domain to backend CORS settings
- Update `main.py` CORS configuration

**3. Build Fails**
- Check Node/Python versions
- Verify all dependencies in requirements.txt/package.json
- Check build logs for specific errors

**4. Environment Variables Not Working**
- Restart service after adding variables
- Check variable names (case-sensitive)
- Verify variables are set in correct service

---

## 📚 Additional Resources

- [Vercel Documentation](https://vercel.com/docs)
- [Render Documentation](https://render.com/docs)
- [Railway Documentation](https://docs.railway.app)
- [DigitalOcean Tutorials](https://www.digitalocean.com/community/tutorials)
- [Docker Documentation](https://docs.docker.com)

---

## ✅ You're Ready to Deploy!

Choose your deployment method and follow the steps. Your HealthPredict application will be live and accessible to users worldwide! 🌍

Need help? Check the troubleshooting section or reach out to the community!
