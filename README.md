# Disease Prediction Website

A comprehensive full-stack disease prediction platform with user interface and admin panel.

## 🏗️ Tech Stack

### Frontend
- **Next.js 14** with App Router
- **TypeScript** for type safety
- **Tailwind CSS** for styling
- **Shadcn/ui** for components
- **React Hook Form** for forms
- **Chart.js** for analytics

### Backend
- **FastAPI** (Python)
- **PostgreSQL** database
- **Redis** for caching
- **JWT** authentication
- **SQLAlchemy** ORM

### Machine Learning
- **scikit-learn** for ML models
- **pandas** for data processing
- **numpy** for numerical operations

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- Python 3.9+
- PostgreSQL 14+
- Redis (optional)

### Installation

1. **Clone and install dependencies:**
```bash
npm run install:all
```

2. **Set up environment variables:**
```bash
# Copy example env files
cp frontend/.env.example frontend/.env.local
cp backend/.env.example backend/.env
```

3. **Set up database:**
```bash
cd backend
python -c "from database.init_db import init_db; init_db()"
```

4. **Start development servers:**
```bash
npm run dev
```

This will start:
- Frontend: http://localhost:3000
- Backend API: http://localhost:8000
- API Docs: http://localhost:8000/docs

## 📁 Project Structure

```
disease-prediction-app/
├── frontend/                 # Next.js frontend
│   ├── app/                 # App router pages
│   │   ├── (auth)/         # Authentication pages
│   │   ├── (user)/         # User dashboard
│   │   ├── admin/          # Admin panel
│   │   └── api/            # API routes
│   ├── components/         # React components
│   ├── lib/               # Utilities and config
│   └── types/             # TypeScript types
├── backend/                # FastAPI backend
│   ├── app/               # Application code
│   │   ├── api/           # API endpoints
│   │   ├── models/        # Database models
│   │   ├── services/      # Business logic
│   │   └── admin/         # Admin functionality
│   ├── ml/                # ML models and inference
│   └── database/          # Database setup
├── ml-models/             # ML model training
└── docs/                  # Documentation
```

## 🔑 Key Features

### User Features
- ✅ User registration and authentication
- ✅ Symptom input and disease prediction
- ✅ Prediction history and results
- ✅ Healthcare provider directory
- ✅ Mobile-responsive design

### Admin Features
- ✅ User management dashboard
- ✅ Prediction analytics and monitoring
- ✅ ML model management
- ✅ Content management system
- ✅ System health monitoring

## 🛡️ Security & Compliance

- JWT-based authentication
- Role-based access control
- Data encryption and privacy protection
- Medical disclaimers and legal compliance
- GDPR/HIPAA considerations

## 📱 Mobile Support

Fully responsive design optimized for:
- Desktop (1200px+)
- Tablet (768px - 1199px)
- Mobile (320px - 767px)

## 🚨 Important Disclaimers

⚠️ **This application is for educational and informational purposes only. It is NOT a substitute for professional medical advice, diagnosis, or treatment. Always consult with qualified healthcare professionals for medical concerns.**

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📞 Support

For support and questions, please open an issue in the GitHub repository.
