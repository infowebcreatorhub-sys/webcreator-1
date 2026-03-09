#!/bin/bash

echo "🚀 WebCreatorsHub - Quick Start Script"
echo "========================================"
echo ""

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo -e "${YELLOW}Node.js is not installed. Please install Node.js 18+ first.${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Node.js $(node --version) detected${NC}"

# Check if PostgreSQL is installed
if ! command -v psql &> /dev/null; then
    echo -e "${YELLOW}⚠ PostgreSQL not found. You'll need to install it manually.${NC}"
    echo "Install: sudo apt install postgresql (Ubuntu/Debian)"
else
    echo -e "${GREEN}✓ PostgreSQL detected${NC}"
fi

echo ""
echo -e "${BLUE}Step 1: Installing dependencies...${NC}"

# Install frontend dependencies
npm install
if [ $? -ne 0 ]; then
    echo -e "${YELLOW}Failed to install frontend dependencies${NC}"
    exit 1
fi

# Install backend dependencies
cd backend
npm install
if [ $? -ne 0 ]; then
    echo -e "${YELLOW}Failed to install backend dependencies${NC}"
    exit 1
fi
cd ..

echo -e "${GREEN}✓ Dependencies installed${NC}"

echo ""
echo -e "${BLUE}Step 2: Setting up environment files...${NC}"

# Check if backend .env exists
if [ ! -f backend/.env ]; then
    echo -e "${YELLOW}Creating backend/.env from template...${NC}"
    cp backend/.env.example backend/.env
    echo -e "${YELLOW}⚠ Please edit backend/.env with your database credentials and secrets${NC}"
fi

# Check if frontend .env.local exists
if [ ! -f .env.local ]; then
    echo "NEXT_PUBLIC_API_URL=http://localhost:5000/api" > .env.local
    echo -e "${GREEN}✓ Created .env.local${NC}"
fi

echo ""
echo -e "${BLUE}Step 3: Database setup${NC}"
echo "Would you like to run database migrations now? (y/n)"
read -r response

if [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
    cd backend
    echo "Running Prisma migrations..."
    npx prisma generate
    npx prisma migrate dev --name init
    cd ..
    echo -e "${GREEN}✓ Database migrations complete${NC}"
else
    echo -e "${YELLOW}Skipped migrations. Run manually with: cd backend && npx prisma migrate dev${NC}"
fi

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}✓ Setup Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "To start development:"
echo ""
echo -e "${BLUE}Terminal 1 (Backend):${NC}"
echo "  cd backend && npm run dev"
echo ""
echo -e "${BLUE}Terminal 2 (Frontend):${NC}"
echo "  npm run dev"
echo ""
echo -e "Frontend: ${GREEN}http://localhost:3000${NC}"
echo -e "Backend:  ${GREEN}http://localhost:5000${NC}"
echo ""
echo "📚 Read README.md for detailed documentation"
echo "🚀 Read DEPLOYMENT.md for production deployment"
echo ""
