# 🚀 Complete Deployment Guide

## Quick Deploy Commands

### Backend (Railway)
```bash
# 1. Install Railway CLI
npm install -g @railway/cli

# 2. Login to Railway
railway login

# 3. Deploy backend
cd backend
railway deploy

# 4. Add PostgreSQL database
railway add postgresql

# 5. Set environment variables
railway variables set NODE_ENV=production
railway variables set JWT_SECRET=your_super_secret_jwt_key_here
railway variables set FRONTEND_URL=https://your-vercel-app.vercel.app
```

### Frontend (Vercel)
```bash
# 1. Install Vercel CLI
npm install -g vercel

# 2. Login to Vercel
vercel login

# 3. Deploy frontend
vercel --prod

# 4. Set environment variables
vercel env add NEXT_PUBLIC_API_URL
# Enter your Railway backend URL when prompted
```

## Manual Deployment Steps

### Backend Deployment (Railway)

1. **Go to Railway**: [railway.app](https://railway.app)
2. **Sign in** with GitHub
3. **Create New Project** → "Deploy from GitHub repo"
4. **Select your repository**
5. **Add PostgreSQL Database**:
   - Click "New" → "Database" → "PostgreSQL"
   - Copy the `DATABASE_URL`
6. **Set Environment Variables**:
   ```
   NODE_ENV=production
   PORT=3001
   DATABASE_URL=postgresql://postgres:password@host:port/database
   JWT_SECRET=your_super_secret_jwt_key_here_make_it_long_and_random
   JWT_EXPIRES_IN=7d
   FRONTEND_URL=https://your-vercel-app.vercel.app
   ```
7. **Deploy**: Railway will automatically deploy

### Frontend Deployment (Vercel)

1. **Go to Vercel**: [vercel.com](https://vercel.com)
2. **Sign in** with GitHub
3. **Import Project** → Select your repository
4. **Configure**:
   - Framework Preset: Next.js
   - Build Command: `npm run build`
   - Output Directory: `.next`
5. **Set Environment Variables**:
   ```
   NEXT_PUBLIC_API_URL=https://your-railway-app.up.railway.app
   ```
6. **Deploy**: Vercel will automatically deploy

## Environment Variables Reference

### Backend (Railway)
```env
NODE_ENV=production
PORT=3001
DATABASE_URL=postgresql://postgres:password@host:port/database
JWT_SECRET=your_super_secret_jwt_key_here_make_it_long_and_random
JWT_EXPIRES_IN=7d
FRONTEND_URL=https://your-vercel-app.vercel.app
```

### Frontend (Vercel)
```env
NEXT_PUBLIC_API_URL=https://your-railway-app.up.railway.app
```

## Testing Your Deployment

### Backend Health Check
```bash
curl https://your-railway-app.up.railway.app/health
```

Expected response:
```json
{
  "status": "OK",
  "message": "Nyota Platform API is running!",
  "timestamp": "2024-01-01T00:00:00.000Z"
}
```

### Frontend Test
1. Visit your Vercel URL
2. Try the registration flow with test ID: `12345678`
3. Check that API calls work

## Test Data

Use these test ID numbers for demo:
- `12345678` - John Doe (Age 29, Not PWD) ✅
- `87654321` - Mary Wanjiku (Age 34, PWD) ✅
- `11111111` - Peter Kimani (Age 24, Not PWD) ✅
- `22222222` - Grace Akinyi (Age 39, Too old) ❌

## Troubleshooting

### Backend Issues
- Check Railway logs: `railway logs`
- Verify environment variables are set
- Ensure DATABASE_URL is correct

### Frontend Issues
- Check Vercel deployment logs
- Verify NEXT_PUBLIC_API_URL is set correctly
- Check browser console for CORS errors

### CORS Issues
If you get CORS errors, update your backend's FRONTEND_URL environment variable to match your Vercel URL.

## Cost Estimation

### Railway (Backend + Database)
- **Free Tier**: $0/month (limited usage)
- **Pro**: $5/month (unlimited usage)

### Vercel (Frontend)
- **Free Tier**: $0/month (unlimited for personal projects)
- **Pro**: $20/month (for commercial use)

**Total Cost**: $0/month for demo purposes
