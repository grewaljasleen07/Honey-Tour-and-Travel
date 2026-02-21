# 🚀 FREE DEPLOYMENT STEP-BY-STEP GUIDE

## Overview
Deploy your Honey Tour & Travel website completely FREE:
- **Frontend** → Vercel (Free)
- **Backend** → Render (Free)  
- **Database** → MongoDB Atlas (Free 512MB)

**Total Cost**: $0/month ✅

---

## ✅ PART 1: SETUP GITHUB (5 minutes)

### Step 1.1: Create GitHub Account
1. Go to https://github.com
2. Sign up (if don't have account)
3. Create new repository named: `honey-tour-hub`

### Step 1.2: Push Your Code to GitHub
```bash
git remote add origin https://github.com/YOUR-USERNAME/honey-tour-hub.git
git branch -M main
git push -u origin main
```

**Replace `YOUR-USERNAME` with your actual GitHub username**

---

## 📦 PART 2: DEPLOY DATABASE (MongoDB Atlas) - 5 minutes

### Step 2.1: Create MongoDB Account
1. Go to https://www.mongodb.com/cloud/atlas
2. Click "Try Free"
3. Sign up with email
4. Create Organization: `Honey Tour`
5. Create Project: `honey-tour-bookings`

### Step 2.2: Create Cluster
1. Click "Create a Deployment"
2. Select **M0 Sandbox (Free)**
3. Choose region closest to you
4. Click "Create Cluster"
5. **Wait 5-10 minutes for cluster to be created**

### Step 2.3: Create Database User
1. Click "Database Access" in left menu
2. Click "Add New Database User"
3. Set **Username**: `honeytour`
4. Set **Password**: Create strong password (save it!)
5. Click "Add User"

### Step 2.4: Allow Network Access
1. Click "Network Access" in left menu
2. Click "Add IP Address"
3. Select "Allow Access from Anywhere" (0.0.0.0/0)
4. Click "Confirm"

### Step 2.5: Get Connection String
1. Click "Databases" in left menu
2. Click "Connect" button on your cluster
3. Select "Drivers"
4. Copy connection string like:
```
mongodb+srv://honeytour:PASSWORD@cluster.mongodb.net/honey-tour-bookings?retryWrites=true&w=majority
```
5. **Replace PASSWORD with your actual password from Step 2.3**
6. **Save this URL - you'll need it for backend**

---

## 🔧 PART 3: DEPLOY BACKEND (Node.js) - 5 minutes

### Step 3.1: Upload Backend to Render
1. Go to https://render.com
2. Sign up with GitHub account
3. Click "GitHub" → "Authorize"
4. Let it authorize

### Step 3.2: Create Web Service
1. Click "New +" button
2. Click "Web Service"
3. Select your `honey-tour-hub` repository
4. Click "Connect"

### Step 3.3: Configure Service
Fill in these settings:
```
Name: honey-tour-backend
Environment: Node
Build Command: npm install
Start Command: npm start
```

### Step 3.4: Add Environment Variables
Click "Add Environment Variable" and add:

| Key | Value |
|-----|-------|
| `MONGODB_URI` | Your connection string from Step 2.5 |
| `EMAIL_USER` | `harmanjit.grewal76@gmail.com` |
| `EMAIL_PASS` | Your Gmail app password |
| `NODE_ENV` | `production` |
| `PORT` | `5001` |

### Step 3.5: Deploy
1. Click "Create Web Service"
2. **Wait for deployment (3-5 minutes)**
3. You'll see "Your service is live"
4. Click the URL at top - should say "Welcome" or show API
5. **Copy your backend URL** (looks like: `https://honey-tour-backend.onrender.com`)

---

## 🎨 PART 4: DEPLOY FRONTEND (React) - 5 minutes

### Step 4.1: Update Frontend Code
Before deploying, we need to add the backend API URL:

**Edit file: `src/components/BookingForm.tsx`**

Find this line:
```javascript
const apiUrl = `http://${window.location.hostname}:5001/api/bookings`;
```

Replace with:
```javascript
const apiUrl = import.meta.env.VITE_API_URL 
  ? `${import.meta.env.VITE_API_URL}/api/bookings`
  : `http://${window.location.hostname}:5001/api/bookings`;
```

**Commit this change:**
```bash
git add src/components/BookingForm.tsx
git commit -m "Update API URL for production deployment"
git push
```

### Step 4.2: Deploy to Vercel
1. Go to https://vercel.com
2. Sign up with GitHub
3. Click "Add New..." → "Project"
4. Select your `honey-tour-hub` repository
5. Click "Import"

### Step 4.3: Configure Project
1. **Framework Preset**: Select "Vite"
2. **Build Command**: `npm run build`
3. **Output Directory**: `dist`
4. Expand "Environment Variables"

### Step 4.4: Add Environment Variable
Click "Add" and create:
```
Name: VITE_API_URL
Value: https://honey-tour-backend.onrender.com
```
(Use your actual backend URL from Step 3.5)

### Step 4.5: Deploy
1. Click "Deploy"
2. **Wait for deployment (2-3 minutes)**
3. You'll see "Congratulations!"
4. Click "Visit" to see your live website! 🎉

---

## 🧪 PART 5: TEST YOUR DEPLOYMENT

### Test 1: Check Frontend
1. Click your Vercel project URL
2. You should see your Honey Tour website
3. All images and styling should load

### Test 2: Test Booking Submission
1. Go to "Book Now" section
2. Fill in booking form
3. Click "Submit Booking Request"
4. Should show ✅ success message

### Test 3: Check Database
1. Go to MongoDB Atlas
2. Click "Databases"
3. Click "Browse Collections"
4. You should see your booking in `bookings` collection

### Test 4: Check Email
1. Check `harmanjit.grewal76@gmail.com` inbox
2. You should have received booking notification email

---

## 📊 Your Live URLs

After deployment, your website will be at:

**Frontend**: https://your-project.vercel.app
**Backend API**: https://honey-tour-backend.onrender.com
**Database**: MongoDB Atlas (connected via URI)

---

## ⚠️ Important Notes

1. **Render Free Tier**: Services spin down after 15 minutes of inactivity (takes 30 sec to wake up)
2. **MongoDB Storage**: 512MB free (enough for ~5,000 bookings)
3. **Cold Starts**: First request to backend may take 30 seconds
4. **Email**: Make sure Gmail 2FA and app password are already configured
5. **Bandwidth**: Vercel gives 100GB/month (plenty for a website)

---

## 🆘 Troubleshooting

### "Network Error" when submitting booking
- Check backend URL in `VITE_API_URL` environment variable
- Make sure backend is running (check Render dashboard)
- Check CORS settings in backend

### "Booking not saving"
- Verify `MONGODB_URI` connection string is correct
- Check MongoDB Atlas Network Access allows all IPs
- Check backend logs in Render

### "Email not sending"
- Verify email credentials in `.env`
- Check Gmail 2FA is enabled
- Check app password is correct

### "Build fails on Vercel"
- Make sure `npm run build` works locally first
- Check all environment variables are set
- Clear Vercel cache and redeploy

---

## ✅ Success Checklist

- [ ] GitHub repository created and code pushed
- [ ] MongoDB Atlas cluster created
- [ ] Backend deployed to Render
- [ ] Frontend API URL updated
- [ ] Frontend deployed to Vercel
- [ ] Test booking works
- [ ] Email notification received
- [ ] Booking visible in MongoDB

**Congratulations! Your website is live! 🎉**