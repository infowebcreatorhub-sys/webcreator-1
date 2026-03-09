# Production Deployment Guide - WebCreatorsHub

## 🚀 Deployment Options

### Option 1: VPS Deployment (Recommended)

#### Requirements
- Ubuntu 22.04 LTS or similar
- 4GB RAM minimum
- 2 CPU cores
- 40GB storage
- Domain name pointed to server
- SSL certificate (Let's Encrypt)

#### Step 1: Server Setup

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Node.js 18
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Install PostgreSQL
sudo apt install -y postgresql postgresql-contrib

# Install Nginx
sudo apt install -y nginx

# Install PM2 for process management
sudo npm install -g pm2

# Install Docker & Docker Compose (optional)
sudo apt install -y docker.io docker-compose
sudo systemctl start docker
sudo systemctl enable docker
```

#### Step 2: Database Setup

```bash
# Login to PostgreSQL
sudo -u postgres psql

# Create database and user
CREATE DATABASE webcreatorshub;
CREATE USER webcreatorshub WITH ENCRYPTED PASSWORD 'your_secure_password';
GRANT ALL PRIVILEGES ON DATABASE webcreatorshub TO webcreatorshub;
\q
```

#### Step 3: Application Deployment

```bash
# Clone repository
cd /var/www
sudo git clone https://github.com/yourrepo/webcreatorshub.git
cd webcreatorshub

# Install frontend dependencies
sudo npm install
sudo npm run build

# Setup backend
cd backend
sudo npm install

# Configure environment
sudo cp .env.example .env
sudo nano .env  # Edit with your production values

# Run migrations
sudo npx prisma migrate deploy
sudo npx prisma generate

# Build backend
sudo npm run build

cd ..
```

#### Step 4: PM2 Process Management

```bash
# Start backend with PM2
cd /var/www/webcreatorshub/backend
pm2 start dist/server.js --name webcreatorshub-backend

# Start frontend with PM2
cd /var/www/webcreatorshub
pm2 start npm --name webcreatorshub-frontend -- start

# Save PM2 configuration
pm2 save
pm2 startup

# Monitor processes
pm2 status
pm2 logs
```

#### Step 5: Nginx Configuration

```bash
# Create Nginx config
sudo nano /etc/nginx/sites-available/webcreatorshub
```

Add this configuration:

```nginx
# Backend API
server {
    listen 80;
    server_name api.webcreatorshub.in;

    location / {
        proxy_pass http://localhost:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}

# Frontend
server {
    listen 80;
    server_name webcreatorshub.in www.webcreatorshub.in;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

```bash
# Enable site
sudo ln -s /etc/nginx/sites-available/webcreatorshub /etc/nginx/sites-enabled/

# Test Nginx config
sudo nginx -t

# Restart Nginx
sudo systemctl restart nginx
```

#### Step 6: SSL with Let's Encrypt

```bash
# Install Certbot
sudo apt install -y certbot python3-certbot-nginx

# Get SSL certificates
sudo certbot --nginx -d webcreatorshub.in -d www.webcreatorshub.in -d api.webcreatorshub.in

# Auto-renewal is set up automatically
sudo certbot renew --dry-run
```

---

### Option 2: Docker Deployment

#### Using Docker Compose

```bash
# Clone repository
git clone https://github.com/yourrepo/webcreatorshub.git
cd webcreatorshub

# Create production .env
cp .env.example .env
nano .env  # Configure production values

# Build and start
docker-compose up -d

# Run migrations
docker-compose exec backend npx prisma migrate deploy

# View logs
docker-compose logs -f

# Manage containers
docker-compose ps
docker-compose restart
docker-compose down
```

---

### Option 3: Cloud Platforms

#### Vercel (Frontend Only)

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel --prod

# Environment variables
# Set NEXT_PUBLIC_API_URL in Vercel dashboard
```

#### Heroku (Full Stack)

```bash
# Install Heroku CLI
# https://devcenter.heroku.com/articles/heroku-cli

# Login
heroku login

# Create apps
heroku create webcreatorshub-backend
heroku create webcreatorshub-frontend

# Add PostgreSQL
heroku addons:create heroku-postgresql:hobby-dev -a webcreatorshub-backend

# Configure backend
cd backend
git init
heroku git:remote -a webcreatorshub-backend
git add .
git commit -m "Deploy backend"
git push heroku main

# Configure frontend
cd ..
heroku git:remote -a webcreatorshub-frontend
git add .
git commit -m "Deploy frontend"
git push heroku main
```

#### DigitalOcean App Platform

1. Connect GitHub repository
2. Select branch
3. Configure build command: `npm run build`
4. Configure run command: `npm start`
5. Add environment variables
6. Add PostgreSQL database
7. Deploy

---

## 🔐 Production Security Checklist

### Environment Variables
- [ ] Strong JWT_SECRET (min 32 characters)
- [ ] Secure database password
- [ ] Production API keys (Razorpay, etc.)
- [ ] NODE_ENV=production
- [ ] Correct FRONTEND_URL and API URLs

### Database
- [ ] Enable PostgreSQL authentication
- [ ] Restrict database access to localhost
- [ ] Regular backups configured
- [ ] SSL connections enabled

### Application
- [ ] CORS configured for production domain only
- [ ] Rate limiting enabled
- [ ] Input validation on all endpoints
- [ ] SQL injection prevention (Prisma ORM)
- [ ] XSS protection
- [ ] CSRF protection for forms

### Server
- [ ] Firewall enabled (UFW)
- [ ] SSH key-based authentication only
- [ ] Disable root login
- [ ] Fail2ban installed
- [ ] Regular security updates
- [ ] DDoS protection (Cloudflare)

### SSL/HTTPS
- [ ] SSL certificate installed
- [ ] HTTP to HTTPS redirect
- [ ] HSTS header enabled
- [ ] Secure cookie settings

---

## 📊 Monitoring & Maintenance

### Application Monitoring

```bash
# PM2 monitoring
pm2 monit

# View logs
pm2 logs webcreatorshub-backend
pm2 logs webcreatorshub-frontend

# Restart applications
pm2 restart all

# Memory usage
pm2 list
```

### Database Backups

```bash
# Manual backup
sudo -u postgres pg_dump webcreatorshub > backup_$(date +%Y%m%d).sql

# Automated daily backups (crontab)
sudo crontab -e

# Add this line:
0 2 * * * sudo -u postgres pg_dump webcreatorshub > /backups/db_$(date +\%Y\%m\%d).sql

# Restore from backup
sudo -u postgres psql webcreatorshub < backup_20240216.sql
```

### Log Rotation

```bash
# Create logrotate config
sudo nano /etc/logrotate.d/webcreatorshub
```

Add:
```
/var/log/webcreatorshub/*.log {
    daily
    rotate 14
    compress
    delaycompress
    notifempty
    create 0640 www-data www-data
    sharedscripts
}
```

### Performance Monitoring

```bash
# Install htop
sudo apt install htop

# Monitor resources
htop

# Check disk usage
df -h

# Check memory
free -h
```

---

## 🔄 Updates & Deployment

### Updating the Application

```bash
# Pull latest changes
cd /var/www/webcreatorshub
sudo git pull origin main

# Update frontend
sudo npm install
sudo npm run build

# Update backend
cd backend
sudo npm install
sudo npm run build

# Run new migrations
sudo npx prisma migrate deploy

# Restart services
cd ..
pm2 restart all

# Clear PM2 logs if needed
pm2 flush
```

### Zero-Downtime Deployment

```bash
# Use PM2 reload instead of restart
pm2 reload all

# Or reload individual apps
pm2 reload webcreatorshub-backend
pm2 reload webcreatorshub-frontend
```

---

## 🐛 Troubleshooting

### Common Issues

**Backend not starting:**
```bash
# Check logs
pm2 logs webcreatorshub-backend

# Check database connection
sudo -u postgres psql
\c webcreatorshub
\dt

# Verify environment variables
cat backend/.env
```

**Frontend build errors:**
```bash
# Clear Next.js cache
rm -rf .next
npm run build

# Check Node version
node --version  # Should be 18+
```

**Database connection errors:**
```bash
# Check PostgreSQL status
sudo systemctl status postgresql

# Restart PostgreSQL
sudo systemctl restart postgresql

# Check PostgreSQL logs
sudo tail -f /var/log/postgresql/postgresql-*.log
```

**Nginx errors:**
```bash
# Check Nginx status
sudo systemctl status nginx

# Test configuration
sudo nginx -t

# Check error logs
sudo tail -f /var/log/nginx/error.log

# Restart Nginx
sudo systemctl restart nginx
```

---

## 📈 Performance Optimization

### Enable Gzip Compression (Nginx)

```nginx
# Add to nginx.conf
gzip on;
gzip_vary on;
gzip_min_length 1024;
gzip_types text/plain text/css text/xml text/javascript application/x-javascript application/xml+rss application/json;
```

### Redis Caching

```bash
# Install Redis
sudo apt install redis-server

# Configure Redis in backend
# Update backend code to use Redis for session storage and caching
```

### Database Optimization

```sql
-- Create indexes for frequently queried fields
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_services_user_id ON services(user_id);
CREATE INDEX idx_invoices_user_id ON invoices(user_id);
```

---

## 🎯 Production Launch Checklist

- [ ] All environment variables configured
- [ ] Database migrations run successfully
- [ ] SSL certificates installed
- [ ] Domain DNS configured
- [ ] Firewall rules configured
- [ ] Backups scheduled
- [ ] Monitoring set up
- [ ] Error tracking configured (Sentry)
- [ ] Payment gateway tested (sandbox → production)
- [ ] Email service configured
- [ ] Analytics installed (Google Analytics)
- [ ] SEO meta tags configured
- [ ] robots.txt and sitemap.xml added
- [ ] Performance tested (Lighthouse score 90+)
- [ ] Security scan completed
- [ ] Load testing performed
- [ ] Documentation updated
- [ ] Support system ready
- [ ] Legal pages added (Terms, Privacy, Refund)

---

**Deployment Guide Version 1.0**
*Last updated: February 2024*
