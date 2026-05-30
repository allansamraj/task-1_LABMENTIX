#!/bin/bash

# SpeakFlow Installation Script
# This script automates the setup process

echo "🚀 SpeakFlow Installation Script"
echo "=================================="
echo ""

# Check Node.js installation
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 16 or higher."
    exit 1
fi

echo "✅ Node.js is installed: $(node --version)"
echo "✅ NPM is installed: $(npm --version)"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
npm install
cd client && npm install && cd ..
cd server && npm install && cd ..

echo ""
echo "✅ Dependencies installed successfully!"
echo ""

# Create .env files
echo "📝 Creating environment files..."

if [ ! -f "client/src/.env.local" ]; then
    cp client/src/.env.example client/src/.env.local
    echo "✅ Created client/src/.env.local - Please fill in your credentials"
fi

if [ ! -f "server/.env" ]; then
    cp server/.env.example server/.env
    echo "✅ Created server/.env - Please fill in your credentials"
fi

echo ""
echo "🎉 Installation complete!"
echo ""
echo "📋 Next steps:"
echo "1. Fill in environment variables in client/src/.env.local"
echo "2. Fill in environment variables in server/.env"
echo "3. Read QUICK_START.md for setup instructions"
echo "4. Run: npm run dev"
echo ""
echo "Happy coding! 💻"
