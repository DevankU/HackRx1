#!/bin/bash

# GitHub Repository Setup Script for Railway Deployment
# Run this script from the deployment folder

echo "🚀 Setting up GitHub repository for Railway deployment..."

# Initialize git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: RAG System for Railway deployment

- FastAPI-based RAG system with Pinecone integration
- Multi-agent architecture with LangGraph
- Insurance-specific document processing
- Optimized for hackathon deployment
- Docker image size under 4GB
- Parallel question processing
- Automatic embedding cleanup"

echo "✅ Git repository initialized!"
echo ""
echo "📋 Next steps:"
echo "1. Create a new repository on GitHub"
echo "2. Copy the remote URL from GitHub"
echo "3. Run these commands:"
echo ""
echo "   git remote add origin https://github.com/yourusername/your-repo-name.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "4. Then deploy to Railway:"
echo "   - Go to railway.app"
echo "   - Create new project from GitHub repo"
echo "   - Add environment variables (GROQ_API_KEY, PINECONE_API_KEY)"
echo "   - Deploy!"
echo ""
echo "🎯 Your webhook URL will be: https://your-app-name.up.railway.app/hackrx/run"
