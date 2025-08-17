#!/bin/bash

echo "🚀 Starting GameOn Deployment Process..."

# Build frontend
echo "📦 Building frontend..."
cd gameon-website
npm install
npm run build

echo "✅ Frontend build complete!"

# Backend is ready for deployment
echo "🔧 Backend is configured for deployment"

echo "🎉 Deployment preparation complete!"
echo ""
echo "Next steps:"
echo "1. Deploy backend to Railway/Render"
echo "2. Update frontend environment variables with backend URL"
echo "3. Deploy frontend to Vercel"
echo ""
echo "See DEPLOYMENT_GUIDE.md for detailed instructions"