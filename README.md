# TeamPulse — Weekly Report Generator & Team Dashboard

A premium full-stack application for team weekly reporting with AI insights.

## Tech Stack
- **Frontend**: React 18 + Vite, Framer Motion, Recharts, React Router v6
- **Backend**: Node.js + Express.js, JWT Auth, bcrypt
- **Database**: MySQL 8
- **AI**: Google Gemini API (with smart mock fallback)

## 🚀 Quick Start

### 1. Setup MySQL Database
```bash
# Run schema first, then seed data:
mysql -u root < backend/database/schema.sql
mysql -u root < backend/database/seed.sql
```

### 2. Start Backend
```bash
cd backend
npm install
npm run dev
# Runs on http://localhost:5000
```

### 3. Start Frontend
```bash
cd frontend
npm install
npm run dev
# Runs on http://localhost:5173
```

### 4. Add Gemini API Key (optional)
Edit `backend/.env` and replace `YOUR_API_KEY_HERE` with your actual key.

## 🔑 Demo Credentials
| Role    | Email                | Password    |
|---------|----------------------|-------------|
| Manager | manager@demo.com     | password123 |
| Member  | alex@demo.com        | password123 |
| Member  | jordan@demo.com      | password123 |
| Member  | maya@demo.com        | password123 |

## 📁 Project Structure
```
weekly-report-app/
├── backend/          # Node.js + Express API (port 5000)
│   ├── database/     # MySQL schema + seed data
│   └── src/
│       ├── config/   # Database config
│       ├── controllers/
│       ├── middleware/  # Auth, RBAC
│       ├── models/
│       └── routes/
└── frontend/         # React + Vite (port 5173)
    └── src/
        ├── components/  # Reusable UI components
        ├── pages/       # Route pages
        ├── services/    # API service layer
        ├── context/     # Auth context
        └── styles/      # Global CSS + design tokens
```

## Features
- ✅ JWT authentication with role-based access
- ✅ Team Member: create/edit/submit weekly reports
- ✅ Manager: team dashboard with filters and charts
- ✅ 4 animated charts (trend, submission, workload, activity)
- ✅ Project/category management
- ✅ AI chat assistant (Gemini + smart mock)
- ✅ Premium dark UI with Framer Motion animations
- ✅ Fully responsive (mobile + desktop)
