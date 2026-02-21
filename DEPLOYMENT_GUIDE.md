# Free Deployment Guide for Honey Tour & Travel

## Overview
You have 3 components to deploy:
1. **React Frontend** → Vercel or Netlify (FREE)
2. **Node.js Backend** → Render or Railway (FREE)
3. **MongoDB Database** → MongoDB Atlas (FREE - 512MB)

## Step 1: Deploy MongoDB Database

### 1.1 MongoDB Atlas Setup
1. Go to https://www.mongodb.com/cloud/atlas
2. Click "Try Free"
3. Create account
4. Create Organization and Project
5. Create a Cluster (M0 - Free tier)
6. Wait for cluster to be created (5-10 minutes)
7. Click "Connect" → "Drivers"
8. Copy the connection string: `mongodb+srv://username:password@cluster.mongodb.net/honey-tour-bookings?retryWrites=true&w=majority`
9. Add your IP to Network Access (or allow all: 0.0.0.0/0)

### 1.2 Save Your Connection String
Replace in `backend/.env`:
```
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/honey-tour-bookings
```

---

## Step 2: Deploy Backend (Node.js)

### Option A: Using Render (Recommended - Easiest)

1. Go to https://render.com
2. Sign up with GitHub account
3. Click "New +" → "Web Service"
4. Connect your GitHub repository
5. Configure:
   - **Name**: honey-tour-backend
   - **Environment**: Node
   - **Build**: `npm install`
   - **Start**: `npm start`
6. Add Environment Variables:
   ```
   EMAIL_USER=harmanjit.grewal76@gmail.com
   EMAIL_PASS=your-app-password
   MONGODB_URI=your-connection-string
   NODE_ENV=production
   ```
7. Click "Create Web Service"
8. Wait for deployment (3-5 minutes)
9. Copy your backend URL: `https://honey-tour-backend.onrender.com`

### Option B: Using Railway

1. Go to https://railway.app
2. Sign up with GitHub
3. Click "New Project" → "Deploy from GitHub repo"
4. Select your repository
5. Add Variables (same as above)
6. Deploy

---

## Step 3: Update Backend for Production

Edit `backend/server.js` - change MongoDB connection:

```javascript
// Replace:
mongoose.connect('mongodb://localhost:27017/honey-tour-bookings', {

// With:
mongoose.connect(process.env.MONGODB_URI, {
```

Also update `backend/package.json` - add start script:
```json
"scripts": {
  "start": "node server.js",
  "dev": "nodemon server.js"
}
```

---

## Step 4: Deploy Frontend (React)

### Option A: Using Vercel (Easiest)

1. Go to https://vercel.com
2. Sign up with GitHub
3. Click "New Project" → Import your repository
4. Configure:
   - **Framework Preset**: Vite
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
5. Add Environment Variable:
   ```
   VITE_API_URL=https://your-backend-url.onrender.com
   ```
6. Click "Deploy"

### Option B: Using Netlify

1. Go to https://netlify.com
2. Sign up with GitHub
3. Click "Add new site" → "Import an existing project"
4. Select repository
5. Configure:
   - **Build Command**: `npm run build`
   - **Publish Directory**: `dist`
6. Add Environment Variable:
   ```
   VITE_API_URL=https://your-backend-url.onrender.com
   ```
7. Deploy

---

## Step 5: Update Frontend API URL

### Update `src/components/BookingForm.tsx`:

Replace line with API URL:
```javascript
// Before:
const apiUrl = `http://${window.location.hostname}:5001/api/bookings`;

// After:
const apiUrl = `${import.meta.env.VITE_API_URL}/api/bookings`;
```

---

## Step 6: Enable CORS in Backend

Edit `backend/server.js`:
```javascript
app.use(cors({
  origin: [
    'https://your-frontend-domain.vercel.app',
    'https://your-frontend-domain.netlify.app'
  ],
  credentials: true
}));
```

---

## Final Deployment Checklist

- [ ] MongoDB Atlas cluster created and connection string obtained
- [ ] Backend deployed to Render/Railway with environment variables
- [ ] Frontend API URL updated
- [ ] Frontend deployed to Vercel/Netlify
- [ ] CORS enabled in backend
- [ ] Test booking submission from deployed frontend
- [ ] Check MongoDB Atlas for saved bookings
- [ ] Verify email notifications are sent

---

## Your Final URLs Will Be:

- **Frontend**: `https://honey-tour.vercel.app` (or your domain)
- **Backend API**: `https://honey-tour-backend.onrender.com/api/bookings`
- **Database**: MongoDB Atlas (connected via URI)

---

## Free Tier Limits:

- **Vercel**: 100GB bandwidth/month (plenty)
- **Render**: Auto-spins down after 15 min inactivity (free tier)
- **MongoDB Atlas**: 512MB storage (enough for many bookings)
- **Railway**: $5/month free credit

---

## Important Notes:

1. **Cold starts**: Render/Railway free tier may take 30 seconds to wake up
2. **MongoDB**: No need to restart server when updating connection string
3. **Environmental variables**: Must be set in deployment platform
4. **Backups**: MongoDB Atlas auto-backups (free tier limited)
5. **Email**: Ensure Gmail 2FA and app password are still configured