# WebCreatorsHub - Full Stack IT Solutions Platform

> **Production-ready MVP** with Game Hosting, VPS Hosting, custom billing system, and client dashboard.

## 🚀 Features

### ✅ Implemented
- **Frontend**: Next.js 14 + TypeScript + TailwindCSS + Framer Motion
- **Backend**: Node.js + Express + TypeScript + Prisma ORM
- **Database**: PostgreSQL with complete schema
- **Authentication**: JWT-based auth with register/login
- **Services Management**: Create and manage hosting services
- **Custom Billing System**: Invoice generation, payment tracking
- **Client Dashboard**: View services, invoices, and stats
- **Responsive Design**: Gaming/tech aesthetic with glassmorphism
- **Docker Support**: Full containerization ready

### 📋 Database Models
- Users (with roles)
- Services (Game/VPS/Dedicated hosting)
- Invoices (with GST calculation)
- Transactions (payment tracking)
- Tickets (support system)
- Plans (predefined hosting plans)

---

## 🛠️ Tech Stack

### Frontend
- **Framework**: Next.js 14 (App Router)
- **Language**: TypeScript
- **Styling**: TailwindCSS
- **Animations**: Framer Motion
- **Fonts**: Orbitron (display) + Rajdhani (body)
- **Icons**: Lucide React
- **HTTP Client**: Axios
- **State**: React Hooks + Cookies

### Backend
- **Runtime**: Node.js
- **Framework**: Express.js
- **Language**: TypeScript
- **ORM**: Prisma
- **Database**: PostgreSQL
- **Auth**: JWT + bcryptjs
- **Validation**: Express Validator

---

## 📦 Installation

### Prerequisites
- Node.js 18+
- PostgreSQL 13+
- npm or yarn

### 1. Clone & Install Dependencies

```bash
# Clone repository
git clone https://github.com/yourrepo/webcreatorshub.git
cd webcreatorshub

# Install frontend dependencies
npm install

# Install backend dependencies
cd backend
npm install
cd ..
```

### 2. Configure Environment Variables

**Backend** - Create `backend/.env`:
```env
DATABASE_URL="postgresql://username:password@localhost:5432/webcreatorshub?schema=public"
PORT=5000
NODE_ENV=development
JWT_SECRET=your_super_secret_jwt_key_change_this
JWT_EXPIRE=7d
RAZORPAY_KEY_ID=your_razorpay_key
RAZORPAY_KEY_SECRET=your_razorpay_secret
FRONTEND_URL=http://localhost:3000
```

**Frontend** - Create `.env.local`:
```env
NEXT_PUBLIC_API_URL=http://localhost:5000/api
```

### 3. Setup Database

```bash
cd backend

# Generate Prisma Client
npx prisma generate

# Run migrations
npx prisma migrate dev --name init

# (Optional) Seed database
npx prisma db seed
```

### 4. Run Development Servers

**Terminal 1 - Backend**:
```bash
cd backend
npm run dev
# Server runs on http://localhost:5000
```

**Terminal 2 - Frontend**:
```bash
npm run dev
# App runs on http://localhost:3000
```

---

## 🐳 Docker Deployment

### Quick Start with Docker Compose

```bash
# Create .env file in root directory
cp .env.example .env

# Edit .env and set your passwords and secrets
nano .env

# Build and start all services
docker-compose up -d

# Run database migrations
docker-compose exec backend npx prisma migrate deploy

# View logs
docker-compose logs -f
```

Services will be available at:
- Frontend: http://localhost:3000
- Backend API: http://localhost:5000
- PostgreSQL: localhost:5432

### Individual Docker Build

**Backend**:
```bash
cd backend
docker build -t webcreatorshub-backend .
docker run -p 5000:5000 --env-file .env webcreatorshub-backend
```

**Frontend**:
```bash
docker build -t webcreatorshub-frontend .
docker run -p 3000:3000 -e NEXT_PUBLIC_API_URL=http://localhost:5000/api webcreatorshub-frontend
```

---

## 📁 Project Structure

```
webcreatorshub/
├── app/                      # Next.js App Router
│   ├── auth/                 # Authentication pages
│   │   ├── login/
│   │   └── register/
│   ├── dashboard/            # Client dashboard
│   ├── services/             # Service pages
│   ├── globals.css           # Global styles
│   ├── layout.tsx            # Root layout
│   └── page.tsx              # Home page
├── components/
│   ├── layout/               # Layout components
│   │   ├── Navigation.tsx
│   │   └── Footer.tsx
│   ├── sections/             # Page sections
│   │   ├── HeroSection.tsx
│   │   ├── ServicesSection.tsx
│   │   └── WhyChooseUs.tsx
│   └── ui/                   # UI components
├── backend/
│   ├── src/
│   │   ├── controllers/      # Request handlers
│   │   │   ├── auth.controller.ts
│   │   │   ├── service.controller.ts
│   │   │   └── invoice.controller.ts
│   │   ├── routes/           # API routes
│   │   ├── middleware/       # Auth & validation
│   │   ├── models/           # Type definitions
│   │   └── server.ts         # Express app
│   ├── prisma/
│   │   └── schema.prisma     # Database schema
│   ├── .env.example
│   ├── Dockerfile
│   └── package.json
├── public/                   # Static assets
├── docker-compose.yml
├── Dockerfile
├── next.config.js
├── tailwind.config.js
└── package.json
```

---

## 🔑 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (protected)

### Services
- `GET /api/services` - Get user services (protected)
- `POST /api/services` - Create new service (protected)
- `GET /api/services/:id` - Get single service (protected)
- `PATCH /api/services/:id` - Update service (protected)
- `DELETE /api/services/:id` - Cancel service (protected)

### Invoices
- `GET /api/invoices` - Get user invoices (protected)
- `GET /api/invoices/:id` - Get single invoice (protected)
- `POST /api/invoices/:id/pay` - Pay invoice (protected)

### Dashboard
- `GET /api/dashboard/stats` - Get dashboard stats (protected)

### Plans
- `GET /api/plans` - Get all plans
- `GET /api/plans/:type` - Get plans by type

---

## 🎨 Design System

### Colors
- **Primary**: Neon Blue (#00f3ff)
- **Secondary**: Neon Purple (#bf00ff)
- **Accent**: Neon Pink (#ff006e), Neon Green (#39ff14)
- **Background**: Dark (#0a0a0f)
- **Card**: Dark Card (#13131a)

### Typography
- **Display**: Orbitron (headings, logo)
- **Body**: Rajdhani (paragraphs, UI)

### Components
- Glassmorphism cards
- Neon gradient borders
- Animated hover states
- Grid backgrounds
- Responsive navigation

---

## 🚧 Roadmap & Next Steps

### Phase 2 - Enhanced Features
- [ ] Payment gateway integration (Razorpay/Stripe)
- [ ] Email notifications (NodeMailer)
- [ ] Support ticket system UI
- [ ] Admin panel
- [ ] Server provisioning API integration (Pterodactyl)
- [ ] Resource usage monitoring
- [ ] Invoice PDF generation
- [ ] Two-factor authentication (2FA)

### Phase 3 - Advanced Features
- [ ] VPS provisioning (Proxmox/SolusVM)
- [ ] Domain management (ResellerClub API)
- [ ] cPanel/Plesk integration
- [ ] Cloudflare DNS automation
- [ ] Analytics dashboard
- [ ] Referral program
- [ ] Knowledge base / Documentation
- [ ] Live chat support

### Phase 4 - Optimization
- [ ] Redis caching
- [ ] Rate limiting
- [ ] CDN integration
- [ ] Database optimization
- [ ] Server monitoring
- [ ] Automated backups
- [ ] Load balancing
- [ ] Performance optimization

---

## 🔐 Security Features

- JWT-based authentication
- Password hashing with bcrypt
- SQL injection prevention (Prisma)
- CORS protection
- Environment variable security
- Input validation
- Protected API routes
- Secure cookie handling

---

## 📊 Database Schema

### Users Table
- ID, name, email, phone, password (hashed)
- Role (client/admin)
- Email verification status
- Timestamps

### Services Table
- Service type, name, plan, status
- Billing cycle, price, auto-renew
- Server credentials (IP, port, username, password)
- Resources (RAM, CPU, storage, bandwidth)
- Metadata (JSON)

### Invoices Table
- Invoice number, amounts, tax (GST)
- Status, due date, payment date
- Line items (JSON)
- Related service and user

### Transactions Table
- Payment method, status, amount
- External payment ID
- Related invoice

---

## 🧪 Testing

```bash
# Backend tests (to be implemented)
cd backend
npm test

# Frontend tests (to be implemented)
npm test
```

---

## 📝 Environment Variables Reference

### Backend (.env)
| Variable | Description | Example |
|----------|-------------|---------|
| DATABASE_URL | PostgreSQL connection | postgresql://user:pass@host:5432/db |
| PORT | Server port | 5000 |
| NODE_ENV | Environment | development/production |
| JWT_SECRET | JWT signing key | random_secret_key |
| JWT_EXPIRE | Token expiration | 7d |
| RAZORPAY_KEY_ID | Payment gateway key | rzp_test_xxx |
| RAZORPAY_KEY_SECRET | Payment gateway secret | xxx |
| FRONTEND_URL | Frontend URL | http://localhost:3000 |

### Frontend (.env.local)
| Variable | Description | Example |
|----------|-------------|---------|
| NEXT_PUBLIC_API_URL | Backend API URL | http://localhost:5000/api |

---

## 🤝 Contributing

This is an MVP. Future contributions welcome for:
- Bug fixes
- Feature enhancements
- Documentation improvements
- Testing coverage

---

## 📄 License

Copyright © 2024 WebCreatorsHub. All rights reserved.

---

## 📞 Support

- **Website**: https://webcreatorshub.in
- **Email**: support@webcreatorshub.in
- **Documentation**: Coming soon

---

## 🎯 Getting Started Checklist

- [ ] Install Node.js 18+
- [ ] Install PostgreSQL
- [ ] Clone repository
- [ ] Install dependencies (frontend + backend)
- [ ] Configure environment variables
- [ ] Run database migrations
- [ ] Start backend server
- [ ] Start frontend server
- [ ] Create test account
- [ ] Explore dashboard
- [ ] Review code structure
- [ ] Plan customizations

---

**Built with ❤️ for WebCreatorsHub**

*Powering Your Digital Infrastructure*
