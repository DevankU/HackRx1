# Railway Deployment Guide

## Quick Deploy to Railway

### Step 1: Create GitHub Repository

1. Create a new GitHub repository
2. Upload all files from the `deployment` folder to your GitHub repo
3. Make sure all files are in the root directory of your repo

### Step 2: Deploy to Railway

1. Go to [Railway.app](https://railway.app)
2. Sign up/Login with your GitHub account
3. Click "New Project" → "Deploy from GitHub repo"
4. Select your repository
5. Railway will automatically detect it's a Python project

### Step 3: Configure Environment Variables

In Railway dashboard, go to your project → Variables tab and add:

```
GROQ_API_KEY=your_groq_api_key_here
PINECONE_API_KEY=your_pinecone_api_key_here
PORT=8000
```

### Step 4: Deploy

1. Railway will automatically start deploying
2. Wait for deployment to complete (usually 3-5 minutes)
3. You'll get a public URL like: `https://your-app-name.up.railway.app`

### Step 5: Test Your Deployment

Use this curl command to test:

```bash
curl -X POST "https://your-app-name.up.railway.app/hackrx/run" \
     -H "Authorization: Bearer dbbdb701cfc45d4041e22a03edbfc65753fe9d7b4b9ba1df4884e864f3bb934d" \
     -H "Content-Type: application/json" \
     -d '{
       "documents": "https://hackrx.blob.core.windows.net/assets/Arogya%20Sanjeevani%20Policy%20-%20CIN%20-%20U10200WB1906GOI001713%201.pdf?sv=2023-01-03&st=2025-07-21T08%3A29%3A02Z&se=2025-09-22T08%3A29%3A00Z&sr=b&sp=r&sig=nzrz1K9Iurt%2BBXom%2FB%2BMPTFMFP3PRnIvEsipAX10Ig4%3D",
       "questions": ["What is the grace period for premium payment?"]
     }'
```

### Step 6: Submit Your Webhook URL

For the hackathon, submit this URL:
```
https://your-app-name.up.railway.app/hackrx/run
```

## File Structure

Your GitHub repository should have these files:

```
├── rag.py                  # Main application file
├── requirements.txt        # Python dependencies
├── Dockerfile             # Docker configuration
├── railway.toml           # Railway configuration
├── README.md              # Documentation
├── .gitignore             # Git ignore rules
├── .env.example           # Environment variables template
└── package.json           # Project metadata
```

## Tips for Railway Deployment

1. **Docker Image Size**: The optimized Dockerfile keeps the image under 4GB
2. **Environment Variables**: Always set them in Railway dashboard, never commit them to git
3. **Health Checks**: Railway uses the `/health` endpoint to monitor your app
4. **Logs**: Check Railway dashboard for deployment and runtime logs
5. **Auto-Deploy**: Railway will automatically redeploy when you push to GitHub

## Troubleshooting

### Common Issues:

1. **Build Fails**: Check that all dependencies are in requirements.txt
2. **Runtime Error**: Check Railway logs and ensure environment variables are set
3. **Timeout**: Increase Railway timeout in settings if needed
4. **Memory Issues**: Railway provides 512MB by default, upgrade if needed

### Health Check:
Visit: `https://your-app-name.up.railway.app/health`

### View Metrics:
Visit: `https://your-app-name.up.railway.app/metrics` (requires Bearer token)

## Alternative: Render Deployment

If you prefer Render:

1. Go to [Render.com](https://render.com)
2. Connect GitHub repository
3. Choose "Web Service"
4. Set build command: `pip install -r requirements.txt`
5. Set start command: `python rag.py`
6. Add environment variables
7. Deploy

## Performance Optimization

- Uses Pinecone for fast vector search
- Parallel question processing
- Document caching
- Automatic cleanup
- Optimized Docker layers

Your app should handle the hackathon requirements efficiently!
