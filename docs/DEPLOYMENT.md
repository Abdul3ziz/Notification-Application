# Deployment Guide

This guide covers deploying the Reminder Application to production.

## Architecture Overview

```
┌─────────────────┐
│   Mobile Apps   │
│  (iOS/Android)  │
└────────┬────────┘
         │
         │ HTTPS
         │
┌────────▼─────────────────────────────────┐
│         Load Balancer / CDN               │
└────────┬─────────────┬───────────────────┘
         │             │
    ┌────▼────┐   ┌────▼─────────┐
    │ Backend │   │    Admin      │
    │   API   │   │  Dashboard    │
    │ (Node)  │   │   (React)     │
    └────┬────┘   └───────────────┘
         │
    ┌────▼────────────────┐
    │  PostgreSQL + Redis │
    │     Firebase        │
    │       AWS S3        │
    └─────────────────────┘
```

## Backend Deployment

### Option 1: AWS EC2

1. **Launch EC2 Instance**
   - Ubuntu 22.04 LTS
   - t3.medium or larger
   - Open ports: 22 (SSH), 80 (HTTP), 443 (HTTPS)

2. **Install Dependencies**
```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Install PostgreSQL
sudo apt install -y postgresql postgresql-contrib

# Install Redis
sudo apt install -y redis-server

# Install PM2
sudo npm install -g pm2
```

3. **Setup Application**
```bash
# Clone repository
git clone <your-repo-url>
cd Notification-Application/backend-api

# Install dependencies
npm install

# Build
npm run build

# Configure environment
cp .env.example .env
nano .env  # Edit configuration

# Run migrations
npm run migrate
```

4. **Start with PM2**
```bash
pm2 start dist/server.js --name reminder-api
pm2 startup
pm2 save
```

5. **Setup Nginx**
```bash
sudo apt install -y nginx

# Create Nginx config
sudo nano /etc/nginx/sites-available/reminder-api
```

Nginx configuration:
```nginx
server {
    listen 80;
    server_name api.youromain.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

```bash
sudo ln -s /etc/nginx/sites-available/reminder-api /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

6. **Setup SSL with Let's Encrypt**
```bash
sudo apt install -y certbot python3-certbot-nginx
sudo certbot --nginx -d api.yourdomain.com
```

### Option 2: Heroku

1. **Install Heroku CLI**
```bash
npm install -g heroku
```

2. **Deploy**
```bash
cd backend-api
heroku create reminder-app-api
heroku addons:create heroku-postgresql:hobby-dev
heroku addons:create heroku-redis:hobby-dev
heroku config:set JWT_SECRET=your_secret
heroku config:set FIREBASE_PROJECT_ID=your_project_id
# ... set other environment variables
git push heroku main
```

### Option 3: Docker

1. **Create Dockerfile**
```dockerfile
# backend-api/Dockerfile
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build
EXPOSE 3000
CMD ["npm", "start"]
```

2. **Docker Compose**
```yaml
# docker-compose.yml
version: '3.8'
services:
  api:
    build: ./backend-api
    ports:
      - "3000:3000"
    environment:
      - DB_HOST=db
      - REDIS_HOST=redis
    depends_on:
      - db
      - redis

  db:
    image: postgres:14-alpine
    environment:
      POSTGRES_DB: reminder_app
      POSTGRES_PASSWORD: password
    volumes:
      - postgres_data:/var/lib/postgresql/data

  redis:
    image: redis:alpine

volumes:
  postgres_data:
```

```bash
docker-compose up -d
```

## Admin Dashboard Deployment

### Build for Production

```bash
cd admin-dashboard
npm run build
```

### Option 1: Vercel

```bash
npm install -g vercel
vercel --prod
```

### Option 2: Netlify

```bash
npm install -g netlify-cli
netlify deploy --prod --dir=dist
```

### Option 3: AWS S3 + CloudFront

```bash
aws s3 sync dist/ s3://your-bucket-name
aws cloudfront create-invalidation --distribution-id YOUR_DIST_ID --paths "/*"
```

## Mobile App Deployment

### Android (Google Play)

1. **Build Release APK/AAB**
```bash
cd mobile-app
flutter build appbundle --release
```

2. **Sign the App**
```bash
# Create keystore
keytool -genkey -v -keystore ~/reminder-app.jks -keyalg RSA -keysize 2048 -validity 10000 -alias reminder-app

# Add to android/key.properties
storePassword=<password>
keyPassword=<password>
keyAlias=reminder-app
storeFile=/path/to/reminder-app.jks
```

3. **Upload to Play Console**
- Go to [Google Play Console](https://play.google.com/console)
- Create app
- Upload AAB file
- Complete store listing
- Submit for review

### iOS (App Store)

1. **Build for iOS**
```bash
cd mobile-app
flutter build ipa --release
```

2. **Archive in Xcode**
- Open `ios/Runner.xcworkspace`
- Product > Archive
- Distribute App
- Upload to App Store Connect

3. **Submit via App Store Connect**
- Go to [App Store Connect](https://appstoreconnect.apple.com/)
- Create app
- Upload build
- Complete app information
- Submit for review

## Database Setup (Production)

### Managed PostgreSQL

**AWS RDS:**
```bash
aws rds create-db-instance \
  --db-instance-identifier reminder-db \
  --db-instance-class db.t3.micro \
  --engine postgres \
  --master-username admin \
  --master-user-password <password> \
  --allocated-storage 20
```

**Heroku Postgres:**
```bash
heroku addons:create heroku-postgresql:standard-0
```

### Redis

**AWS ElastiCache:**
```bash
aws elasticache create-cache-cluster \
  --cache-cluster-id reminder-cache \
  --engine redis \
  --cache-node-type cache.t3.micro \
  --num-cache-nodes 1
```

## Environment Variables

### Backend
```env
NODE_ENV=production
PORT=3000
DB_HOST=your-db-host
DB_NAME=reminder_app
DB_USER=your-db-user
DB_PASSWORD=your-db-password
JWT_SECRET=your-secure-secret
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_CLIENT_EMAIL=your-client-email
FIREBASE_PRIVATE_KEY="your-private-key"
AWS_ACCESS_KEY_ID=your-access-key
AWS_SECRET_ACCESS_KEY=your-secret-key
AWS_S3_BUCKET=your-bucket
CORS_ORIGIN=https://admin.yourdomain.com
```

### Admin Dashboard
```env
VITE_API_BASE_URL=https://api.yourdomain.com/api
VITE_FIREBASE_API_KEY=your-api-key
VITE_FIREBASE_PROJECT_ID=your-project-id
```

## Monitoring

### Setup PM2 Monitoring
```bash
pm2 install pm2-logrotate
pm2 set pm2-logrotate:max_size 10M
pm2 set pm2-logrotate:retain 7
```

### Application Monitoring (Optional)
- **Sentry**: Error tracking
- **New Relic**: Performance monitoring
- **DataDog**: Infrastructure monitoring

## Backup Strategy

### Database Backups
```bash
# Daily backup script
pg_dump -U postgres reminder_app | gzip > backup_$(date +%Y%m%d).sql.gz

# Upload to S3
aws s3 cp backup_$(date +%Y%m%d).sql.gz s3://your-backup-bucket/
```

### Automated Backups
- AWS RDS automatic backups
- Heroku Postgres continuous protection

## Security Checklist

- [ ] HTTPS enabled (SSL certificate)
- [ ] Environment variables secured
- [ ] Database credentials rotated
- [ ] Firebase rules configured
- [ ] Rate limiting enabled
- [ ] CORS properly configured
- [ ] SQL injection prevention
- [ ] XSS protection
- [ ] Security headers (Helmet.js)
- [ ] Regular dependency updates
- [ ] API key rotation
- [ ] Backup encryption

## Post-Deployment

1. **Test all endpoints**
```bash
curl https://api.yourdomain.com/health
```

2. **Monitor logs**
```bash
pm2 logs reminder-api
```

3. **Check database connections**
```bash
psql -h your-db-host -U your-user -d reminder_app
```

4. **Verify push notifications**
- Send test broadcast
- Confirm delivery

5. **Load testing** (optional)
```bash
npm install -g artillery
artillery quick --count 100 --num 10 https://api.yourdomain.com/health
```

## Scaling

### Horizontal Scaling
- Load balancer (AWS ALB, Nginx)
- Multiple API instances
- Redis for session management
- CDN for static assets

### Vertical Scaling
- Increase instance size
- Database read replicas
- Redis cluster

## Troubleshooting

### Common Issues

**Connection timeout:**
- Check security groups / firewall
- Verify DATABASE_URL is correct

**Out of memory:**
- Increase instance memory
- Optimize queries
- Add pagination

**High latency:**
- Add caching layer (Redis)
- Optimize database indexes
- Use CDN for static assets

For support, refer to the main [README.md](../README.md)
