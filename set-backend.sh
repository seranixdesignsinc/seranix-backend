#!/bin/bash

# Backend Architecture Setup Script
# Run this in your backend project root directory

echo "🚀 Setting up Backend Architecture..."

# Create main directory structure
mkdir -p src/{config,controllers,services,repositories,middleware,utils,validators,types,routes}
mkdir -p src/config/{database,swagger}
mkdir -p src/middleware/{auth,validation,error}
mkdir -p src/utils/{logger,email,upload}
mkdir -p tests/{unit,integration,e2e}
mkdir -p logs
mkdir -p uploads/{projects,blog,testimonials,temp}

echo "📁 Directory structure created..."

# Create configuration files
cat > src/config/index.ts << 'EOF'
import dotenv from 'dotenv';

dotenv.config();

export const config = {
  env: process.env.NODE_ENV || 'development',
  port: parseInt(process.env.PORT || '5000', 10),
  apiPrefix: process.env.API_PREFIX || '/api/v1',

  database: {
    url: process.env.DATABASE_URL!,
  },

  jwt: {
    secret: process.env.JWT_SECRET!,
    accessExpiry: process.env.JWT_ACCESS_EXPIRY || '15m',
    refreshExpiry: process.env.JWT_REFRESH_EXPIRY || '7d',
  },

  email: {
    provider: process.env.EMAIL_PROVIDER || 'resend',
    apiKey: process.env.EMAIL_API_KEY!,
    from: process.env.EMAIL_FROM || 'noreply@youragency.com',
  },

  cors: {
    origin: process.env.CORS_ORIGIN?.split(',') || ['http://localhost:5173'],
    credentials: true,
  },

  upload: {
    maxSize: parseInt(process.env.MAX_UPLOAD_SIZE || '5242880', 10), // 5MB
    allowedTypes: ['image/jpeg', 'image/png', 'image/webp', 'application/pdf'],
  },

  rateLimit: {
    windowMs: 15 * 60 * 1000, // 15 minutes
    max: 100,
  },
};
EOF

echo "✅ Configuration files created"
echo "✅ All base files created successfully!"
echo ""
echo "📋 Next steps:"
echo "1. Run: chmod +x setup-backend.sh"
echo "2. Run: ./setup-backend.sh"
echo "3. Install dependencies:"
echo "   npm install express cors helmet morgan express-rate-limit zod winston tsx prisma @prisma/client"
echo "4. Install dev dependencies:"
echo "   npm install -D @types/express @types/cors @types/morgan typescript eslint prettier tsx nodemon"
echo "5. Copy .env.example to .env and configure your environment variables"
echo "6. Generate Prisma client: npm run prisma:generate"
echo "7. Run migrations: npm run prisma:migrate"
echo "8. Start development: npm run dev"
