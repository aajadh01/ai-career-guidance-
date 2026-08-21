# AI Career Guidance Mobile App & Platform

A full-stack, production-ready AI-powered career discovery and guidance application designed to guide students from self-discovery to career mastery.

Built with **Flutter 3.35+** on the frontend, **Node.js + Express + MongoDB Atlas** on the backend, and powered by a **deterministic weighted matching engine** + **explainable Gemini AI**.

---

## 🌟 Key Features

### 1. 🧬 Career DNA Profiling
- **8-Dimensional Assessment**: Analyzes Analytical, Technical, Creativity, Communication, Leadership, Problem Solving, Adaptability, and Research traits.
- **Interactive Radar Chart**: Custom-rendered polygonal cognitive profile chart with dynamic vertex metrics and comparison overlays.

### 2. ⚡ Deterministic Career Matching Engine
- Multi-factor evaluation across **Skills**, **Aptitude**, **Interests**, **Work Preferences**, and **Practical Challenges**.
- Generates transparent, normalized scores $(0-100\%)$ for 15+ comprehensive career disciplines (Data Science, AI/ML, Full Stack, Cybersecurity, Cloud, DevOps, UI/UX, Product Management, etc.).

### 3. 🔍 Explainable AI
- Breaks down **Verified Strengths** (where student competencies match or exceed required thresholds) and **Skill Gaps** with exact evidence from user data.
- Never fabricates arbitrary ratings.

### 4. 🔮 What-If Career Simulator
- Allows students to adjust hypothetical proficiencies across multiple skills (e.g. Python $60\% \rightarrow 90\%$, SQL $50\% \rightarrow 80\%$) and recalculates real-time career match impacts instantaneously.

### 5. 🗺️ Dynamic Phased Roadmaps
- Automatically generates tailored learning phases (Foundations $\rightarrow$ Applied Mastery $\rightarrow$ Capstone Projects).
- Interactive checkbox tracking for learning, practice labs, quizzes, and project milestones with live progress percentage updates.

### 6. 🧪 Real-World Practical Challenges
- Career simulation scenarios (e.g., investigating SQL injection logs, debugging race conditions, diagnosing customer churn data).
- Automated AI evaluation reports with scores across **Problem Solving**, **Technical Skill**, **Reasoning**, and **Career Confidence**.

### 7. 🤖 Contextual AI Mentor
- Tailored career counseling with full student context injection (Assessment results, target career, top priority skill gaps, completed roadmap tasks).
- Pre-populated quick prompts and conversational history persistence.

### 8. 📈 Continuous Reassessment
- Measures cognitive and skill shifts over time, rendering a dual-overlay **Previous Twin vs Current Twin** radar chart and updating roadmap priorities.

---

## 📱 Technology Stack

### Frontend (Mobile App)
- **Framework**: Flutter 3.35.7 / Dart 3.9.2 (Material 3)
- **State Management**: Flutter Riverpod 2.6+
- **Navigation & Routing**: GoRouter 14.8+ with nested `StatefulShellRoute`
- **Network**: Dio 5.11+ with JWT Bearer Interceptors & Auto-Retry
- **Storage**: Flutter Secure Storage & SharedPreferences
- **Data Visualization**: Custom Canvas Radar Chart Painter & Progress Rings

### Backend (REST API)
- **Runtime**: Node.js v24+
- **Framework**: Express.js
- **Database**: MongoDB Atlas / Mongoose ORM
- **Authentication**: JWT & bcryptjs Password Hashing
- **Security**: Helmet, CORS, Express Rate Limiting
- **AI Integration**: Google Gemini API adapter with resilient contextual fallback

---

## 📂 Project Architecture

```text
├── backend/
│   ├── src/
│   │   ├── config/          # Database, Environment & AI configuration
│   │   ├── constants/       # 15+ Careers, 50+ Assessment Questions, Seed Data
│   │   ├── controllers/     # Modular controllers (Auth, Assessment, Careers, Roadmap, etc.)
│   │   ├── middleware/      # JWT auth, Validation & Error handlers
│   │   ├── models/          # Mongoose Schemas (User, Assessment, Career, Roadmap, Challenge, etc.)
│   │   ├── routes/          # Express REST API endpoints
│   │   ├── services/        # Deterministic Career Matching, Skill Gap, AI, Roadmap services
│   │   └── utils/           # Database Seeder
│   ├── test/                # Automated Backend Test Suite
│   ├── .env.example
│   └── server.js            # Express Server entry point
│
└── frontend/
    ├── lib/
    │   ├── app/             # App entry, GoRouter configuration & Lavender/Violet Theme
    │   ├── core/
    │   │   ├── constants/   # AppColors, ApiEndpoints
    │   │   ├── network/     # Dio ApiClient
    │   │   ├── storage/     # TokenStorage
    │   │   └── widgets/     # PrimaryButton, StatCard, ProgressRing, RadarChart, CareerCard, etc.
    │   ├── features/
    │   │   ├── auth/        # Splash, Landing, Login, Register
    │   │   ├── onboarding/  # 6-Step Personal, Academic & Skills Wizard
    │   │   ├── assessment/  # Interactive 50-Item Assessment & Career DNA Result
    │   │   ├── dashboard/   # Home dashboard with Readiness Score
    │   │   ├── careers/     # Explore Careers, Search & Career Detail with 4 Tabs
    │   │   ├── roadmap/     # Multi-phase interactive task checkoff
    │   │   ├── simulator/   # What-If multi-skill sliders & real-time recalculation
    │   │   ├── challenges/  # Practical domain scenarios & AI evaluation report
    │   │   ├── mentor/      # Contextual AI Mentor chat
    │   │   ├── resources/   # Filtered Courses, Books, Videos & Practice
    │   │   ├── progress/    # Comprehensive growth tracking
    │   │   ├── profile/     # Student profile & education
    │   │   └── reassessment/# Career Twin comparative evolution
    │   └── shared/          # Models & Riverpod Providers
    └── test/                # Automated Widget & Unit Tests
```

---

## 🚀 Getting Started

### 1. Backend Setup

```bash
cd backend
npm install

# Copy environment template
cp .env.example .env

# (Optional) Seed the database with 15 careers and 50 questions
npm run seed

# Run automated backend test suite
npm test

# Start backend server
npm start
```

Backend will run on `http://localhost:5000` (Health check at `http://localhost:5000/api/health`).

### 2. Frontend Setup

```bash
cd frontend

# Get Flutter packages
flutter pub get

# Run static analysis (Verify 0 errors)
flutter analyze

# Run Flutter automated unit/widget tests
flutter test

# Launch Mobile Application (Android Emulator / Web / Windows)
flutter run
```

---

## 📡 REST API Summary

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `POST` | `/api/auth/register` | Register new student with password hashing |
| `POST` | `/api/auth/login` | Authenticate user & receive JWT token |
| `GET` | `/api/auth/me` | Fetch authenticated user profile |
| `GET` | `/api/users/profile` | Get student academic & skill details |
| `PUT` | `/api/users/profile` | Update onboarding & preferences |
| `GET` | `/api/assessment/questions`| List 50 multidimensional questions |
| `POST` | `/api/assessment/submit` | Submit answers & compute Career DNA |
| `GET` | `/api/assessment/result` | Fetch latest Career DNA radar metrics |
| `GET` | `/api/careers` | Browse all 15+ careers with category filters |
| `GET` | `/api/careers/matches` | Get ranked matches sorted by match score |
| `GET` | `/api/careers/:id` | Career detail (overview, skills, jobs) |
| `GET` | `/api/careers/:id/skill-gap`| Computed skill gaps & priority ratings |
| `GET` | `/api/careers/:id/explanation`| Explainable AI strengths & evidence |
| `GET` | `/api/roadmap` | Get active user roadmap with phased tasks |
| `POST`| `/api/roadmap/generate` | Generate/switch active roadmap |
| `PUT` | `/api/roadmap/tasks/:id` | Toggle task completion & update progress |
| `GET` | `/api/challenges` | Get list of practical domain challenges |
| `POST`| `/api/challenges/:id/submit`| Submit solution for AI rubric evaluation |
| `POST`| `/api/mentor/chat` | Send contextual message to AI Mentor |
| `GET` | `/api/mentor/history` | Retrieve student conversation history |
| `POST`| `/api/simulator/what-if`| Recalculate match scores for hypothetical skills |
| `GET` | `/api/progress` | Progress metrics & skill proficiencies |
| `POST`| `/api/reassessment` | Reassess student and compute Twin deltas |
