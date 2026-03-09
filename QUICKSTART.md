# 🚀 QUICK START - WebCreatorsHub

**Get up and running in 5 minutes!**

## Prerequisites
- Node.js 18+ installed
- PostgreSQL 13+ installed and running
- Git (optional)

---

## Option 1: Automated Setup (Recommended)

```bash
# 1. Navigate to project
cd webcreatorshub

# 2. Run setup script
chmod +x setup.sh
./setup.sh

# 3. Edit backend/.env with your database credentials
nano backend/.env

# 4. Start backend (Terminal 1)
cd backend
npm run dev

# 5. Start frontend (Terminal 2)
cd ..
npm run dev
```

**Done!** Visit http://localhost:3000

---

## Option 2: Manual Setup

### Step 1: Install Dependencies

```bash
# Frontend
npm install

# Backend
cd backend
npm install
cd ..
```

### Step 2: Configure Database

```bash
# Create database in PostgreSQL
sudo -u postgres psql
CREATE DATABASE webcreatorshub;
\q

# Copy environment template
cp backend/.env.example backend/.env
```

**Edit `backend/.env`:**
```env
DATABASE_URL="postgresql://YOUR_USER:YOUR_PASSWORD@localhost:5432/webcreatorshub"
JWT_SECRET="your_random_secret_key_at_least_32_characters"
```

### Step 3: Setup Database

```bash
cd backend
npx prisma generate
npx prisma migrate dev --name init
cd ..
```

### Step 4: Start Development

**Terminal 1 - Backend:**
```bash
cd backend
npm run dev
```

**Terminal 2 - Frontend:**
```bash
npm run dev
```

---

## 🎯 First Steps

1. **Open Browser:** http://localhost:3000
2. **Create Account:** Click "Get Started" → Register
3. **Login:** Use your new credentials
4. **Explore Dashboard:** View your empty dashboard (ready for services!)

---

## 📊 Test the API

```bash
# Health check
curl http://localhost:5000/health

# Register user
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","email":"test@example.com","phone":"+91 1234567890","password":"password123"}'
```

---

## 🐳 Docker Quick Start

```bash
# Create .env file
cp .env.example .env

# Start all services
docker-compose up -d

# Run migrations
docker-compose exec backend npx prisma migrate deploy

# View logs
docker-compose logs -f
```

Access: http://localhost:3000

---

## 🔧 Common Issues

**"Port 3000 already in use"**
```bash
# Kill process on port 3000
lsof -ti:3000 | xargs kill -9
```

**"Database connection error"**
- Check PostgreSQL is running: `sudo systemctl status postgresql`
- Verify credentials in `backend/.env`
- Ensure database exists

**"Module not found"**
```bash
# Clear node_modules and reinstall
rm -rf node_modules backend/node_modules
npm install
cd backend && npm install
```

---

## 📚 Next Steps

- Read **README.md** for detailed documentation
- Check **PROJECT_SUMMARY.md** for what's included
- See **DEPLOYMENT.md** for production deployment
- Explore the code structure
- Customize for your needs

---

## 💡 Quick Tips

- Frontend runs on: http://localhost:3000
- Backend API on: http://localhost:5000
- Database panel: `cd backend && npx prisma studio`
- View logs: Check terminal outputs
- Hot reload: Enabled for both frontend and backend

---

## 🎨 Customization Quick Wins

**Change Brand Colors:**
Edit `tailwind.config.js` → `theme.extend.colors`

**Update Logo/Name:**
Edit `components/layout/Navigation.tsx`

**Modify Hero Text:**
Edit `components/sections/HeroSection.tsx`

**Add New Service:**
Edit `components/sections/ServicesSection.tsx`

---

## 📞 Need Help?

1. Check error messages in terminal
2. Review **README.md** for detailed guides
3. Inspect browser console (F12)
4. Verify all environment variables are set
5. Ensure PostgreSQL is running

---

**You're all set! Happy coding! 🚀**

Built for **WebCreatorsHub** - Powering Your Digital Infrastructure
