#!/bin/bash

echo "🚀 Nyota Platform Deployment Script"
echo "=================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Check if required tools are installed
check_dependencies() {
    print_status "Checking dependencies..."
    
    if ! command -v node &> /dev/null; then
        print_error "Node.js is not installed. Please install Node.js first."
        exit 1
    fi
    
    if ! command -v npm &> /dev/null; then
        print_error "npm is not installed. Please install npm first."
        exit 1
    fi
    
    print_status "Dependencies check passed!"
}

# Deploy backend to Railway
deploy_backend() {
    print_status "Deploying backend to Railway..."
    
    cd backend
    
    # Check if Railway CLI is installed
    if ! command -v railway &> /dev/null; then
        print_warning "Railway CLI not found. Installing..."
        npm install -g @railway/cli
    fi
    
    # Login to Railway (if not already logged in)
    print_status "Logging in to Railway..."
    railway login
    
    # Deploy
    print_status "Deploying to Railway..."
    railway deploy
    
    print_status "Backend deployed! Don't forget to:"
    echo "1. Add PostgreSQL database in Railway dashboard"
    echo "2. Set environment variables in Railway dashboard"
    echo "3. Copy the Railway URL for frontend configuration"
    
    cd ..
}

# Deploy frontend to Vercel
deploy_frontend() {
    print_status "Deploying frontend to Vercel..."
    
    # Check if Vercel CLI is installed
    if ! command -v vercel &> /dev/null; then
        print_warning "Vercel CLI not found. Installing..."
        npm install -g vercel
    fi
    
    # Login to Vercel (if not already logged in)
    print_status "Logging in to Vercel..."
    vercel login
    
    # Deploy
    print_status "Deploying to Vercel..."
    vercel --prod
    
    print_status "Frontend deployed! Don't forget to:"
    echo "1. Set NEXT_PUBLIC_API_URL environment variable in Vercel dashboard"
    echo "2. Update backend FRONTEND_URL with your Vercel URL"
    
    cd ..
}

# Main deployment function
main() {
    echo "Choose deployment option:"
    echo "1) Deploy Backend Only (Railway)"
    echo "2) Deploy Frontend Only (Vercel)"
    echo "3) Deploy Both"
    echo "4) Exit"
    
    read -p "Enter your choice (1-4): " choice
    
    case $choice in
        1)
            check_dependencies
            deploy_backend
            ;;
        2)
            check_dependencies
            deploy_frontend
            ;;
        3)
            check_dependencies
            deploy_backend
            echo ""
            print_warning "Please complete backend setup in Railway dashboard before continuing..."
            read -p "Press Enter when backend is ready..."
            deploy_frontend
            ;;
        4)
            print_status "Exiting..."
            exit 0
            ;;
        *)
            print_error "Invalid choice. Please run the script again."
            exit 1
            ;;
    esac
    
    print_status "Deployment completed!"
    echo ""
    echo "📋 Next Steps:"
    echo "1. Test your backend: curl https://your-railway-app.up.railway.app/health"
    echo "2. Test your frontend: Visit your Vercel URL"
    echo "3. Use test ID '12345678' for demo purposes"
}

# Run main function
main
