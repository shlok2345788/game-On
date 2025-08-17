# 🚀 GameOn Complete Deployment Guide

## Overview
This guide will help you deploy your GameOn application with:
- **Backend**: Node.js API deployed to Railway (or Render)
- **Frontend**: React app deployed to Vercel
- **Database**: MongoDB Atlas (already configured)

## Prerequisites
- Git repository (GitHub recommended)
- Railway account (free tier available)
- Vercel account (free tier available)

---

## 🔧 Backend Deployment (Railway)

### Step 1: Prepare Repository
1. Push your code to GitHub if not already done
2. Make sure your backend code is in the `gameon-backend` folder

### Step 2: Deploy to Railway
1. Go to [Railway.app](https://railway.app) and sign up/login
2. Click "New Project" → "Deploy from GitHub repo"
3. Select your repository
4. Railway will auto-detect it's a Node.js project

### Step 3: Configure Environment Variables
In Railway dashboard, go to Variables tab and add:
```
MONGO_URI=mongodb+srv://shloklokhande07:uWKlspouu4nhaPkK@cluster0.p8wqyae.mongodb.net/
PORT=5001
EMAIL_USER=gameon142307@gmail.com
EMAIL_PASS=bmdd pusa ebur jumr
JWT_SECRET=your_jwt_secret
NODE_ENV=production
```

### Step 4: Configure Build Settings
- **Root Directory**: `gameon-backend`
- **Build Command**: `npm install`
- **Start Command**: `npm start`

### Step 5: Deploy
Railway will automatically deploy. Note your backend URL (e.g., `https://gameon-backend-production.up.railway.app`)

---

## 🌐 Frontend Deployment (Vercel)

### Step 1: Update Environment Variables
1. Update `gameon-website/.env.production` with your Railway backend URL:
```
VITE_API_BASE_URL=https://your-backend-url.up.railway.app
```

### Step 2: Deploy to Vercel
1. Go to [Vercel.com](https://vercel.com) and sign up/login
2. Click "New Project" → Import from GitHub
3. Select your repository

### Step 3: Configure Build Settings
- **Framework Preset**: Vite
- **Root Directory**: `gameon-website`
- **Build Command**: `npm run build`
- **Output Directory**: `dist`

### Step 4: Add Environment Variables
In Vercel dashboard, go to Settings → Environment Variables:
```
VITE_API_BASE_URL=https://your-backend-url.up.railway.app
```

### Step 5: Deploy
Vercel will build and deploy automatically.

---

## 🔄 Update CORS Configuration

After getting your Vercel URL, update the backend CORS configuration:

1. In `gameon-backend/server.js`, update line 17:
```javascript
? ['https://your-actual-vercel-url.vercel.app', 'https://gameon-website.vercel.app'] 
```

2. Redeploy the backend on Railway

---

## 🧪 Testing Deployment

### Backend Testing
Visit: `https://your-backend-url.up.railway.app/api/health`
Should return: `{"status":"OK","message":"GameOn Backend is running!"}`

### Frontend Testing
1. Visit your Vercel URL
2. Test product loading
3. Test order placement
4. Check browser console for any API errors

---

## 🔧 Alternative: Render Deployment

If you prefer Render over Railway:

### Backend on Render:
1. Go to [Render.com](https://render.com)
2. Create new Web Service from GitHub
3. Configure:
   - **Root Directory**: `gameon-backend`
   - **Build Command**: `npm install`
   - **Start Command**: `npm start`
4. Add same environment variables as Railway

---

## 📱 Domain Configuration (Optional)

### Custom Domain for Frontend:
1. In Vercel dashboard → Settings → Domains
2. Add your custom domain
3. Update DNS records as instructed

### Custom Domain for Backend:
1. In Railway dashboard → Settings → Domains
2. Add custom domain
3. Update DNS records

---

## 🚨 Troubleshooting

### Common Issues:

1. **CORS Errors**: Update backend CORS configuration with correct frontend URL
2. **API Not Found**: Check environment variables in frontend
3. **Build Failures**: Ensure all dependencies are in package.json
4. **Database Connection**: Verify MongoDB URI in backend environment

### Debug Steps:
1. Check deployment logs in Railway/Render dashboard
2. Check browser console for frontend errors
3. Test API endpoints directly
4. Verify environment variables are set correctly

---

## 🔄 Continuous Deployment

Both Railway and Vercel support automatic deployments:
- Push to main branch → automatic deployment
- Pull requests → preview deployments

---

## 📊 Monitoring

### Railway:
- View logs in dashboard
- Monitor resource usage
- Set up alerts

### Vercel:
- Analytics dashboard
- Performance monitoring
- Error tracking

---

## 💰 Cost Considerations

### Free Tier Limits:
- **Railway**: 500 hours/month, $5 credit
- **Vercel**: Unlimited personal projects
- **MongoDB Atlas**: 512MB storage

### Scaling:
- Both platforms offer easy scaling options
- Monitor usage and upgrade as needed

---

## 🎉 Success!

Your GameOn application should now be fully deployed and accessible worldwide!

**Frontend**: https://your-app.vercel.app
**Backend**: https://your-backend.up.railway.app
**Database**: MongoDB Atlas (managed)

---

## 📞 Support

If you encounter issues:
1. Check the troubleshooting section
2. Review deployment logs
3. Test API endpoints individually
4. Verify all environment variables

Happy deploying! 🚀