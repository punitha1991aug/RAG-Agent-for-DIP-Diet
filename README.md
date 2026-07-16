# DIP Diet AI Assistant
## RAG-Powered Intelligent Diet Guidance Application

A full-stack, AI-powered web application providing personalized diet guidance based on the **Disciplined & Intelligent Plan (DIP) Diet** by Dr. Biswaroop Roy Chowdhury.

---

## 🌟 Features

| Feature | Description |
|---|---|
| 🏠 **Home Page** | Hero section, DIP Diet introduction, features, benefits, CTA |
| 🔐 **Authentication** | Sign up, login, logout with JWT tokens |
| 👤 **User Profile** | Name, age, gender, height, weight, conditions, goals, preferences |
| 📤 **Document Upload** | Upload PDF, DOCX, TXT with progress tracking |
| 🤖 **RAG AI Chat** | Conversational AI using uploaded DIP Diet documents |
| 🥗 **Meal Planner** | Daily/weekly AI-generated meal plans, save/edit history |
| 🌟 **Diet Recommendations** | Goal-specific food lists, substitutions, schedule |
| 📊 **Nutrition Dashboard** | Macro tracking, charts, daily progress |
| 🔍 **Food Search** | Semantic search across documents + food database |
| 🔔 **Notifications** | Meal timings, water, lifestyle reminders |
| 🛡️ **Admin Panel** | Document management, user monitoring, system stats |

---

## 📁 Project Structure

```
dip-diet-ai/
├── backend/                    # Python FastAPI backend
│   ├── main.py                 # API routes & server
│   ├── config.py               # Settings & environment
│   ├── database.py             # SQLAlchemy models & DB
│   ├── auth.py                 # JWT authentication
│   ├── rag_pipeline.py         # RAG: embed, store, retrieve, generate
│   ├── schemas.py              # Pydantic request/response models
│   ├── requirements.txt        # Python dependencies
│   └── .env.example            # Environment variables template
├── frontend/
│   ├── index.html              # Landing/Home page
│   ├── assets/
│   │   ├── css/styles.css      # Complete design system
│   │   └── js/app.js           # Shared utilities
│   └── pages/
│       ├── login.html          # Sign in page
│       ├── register.html       # Sign up page
│       ├── dashboard.html      # Main dashboard
│       ├── profile.html        # User profile management
│       ├── chat.html           # AI Chat (RAG-powered)
│       ├── meal-plan.html      # Meal planner
│       ├── diet-recommendation.html  # Personalized recommendations
│       ├── nutrition.html      # Nutrition tracker
│       ├── food-search.html    # Semantic food search
│       ├── upload.html         # Document library
│       ├── notifications.html  # Notifications & reminders
│       └── admin.html          # Admin panel
└── data/
    ├── uploads/                # Uploaded documents
    └── vector_store/           # ChromaDB vector storage
```

---

## 🚀 Getting Started

### Prerequisites
- Python 3.9+
- Modern web browser
- OpenAI API key (optional — app works without it using built-in knowledge)

### Backend Setup

```bash
# 1. Navigate to backend directory
cd dip-diet-ai/backend

# 2. Create virtual environment
python -m venv venv
venv\Scripts\activate      # Windows
# source venv/bin/activate  # Linux/Mac

# 3. Install dependencies
pip install -r requirements.txt

# 4. Configure environment
copy .env.example .env
# Edit .env and add your OpenAI API key:
# OPENAI_API_KEY=sk-your-key-here

# 5. Start the server
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

The API will be available at: `http://127.0.0.1:8000`
API Documentation: `http://127.0.0.1:8000/docs`

### Frontend Setup

The frontend is pure HTML/CSS/JS — no build step required!

```bash
# Open the home page directly in your browser
# OR use VS Code Live Server extension
# OR use Python's built-in server:
cd dip-diet-ai
python -m http.server 5500
# Then open http://localhost:5500
```

---

## 🤖 RAG Pipeline

```
📄 Upload Document
    ↓
📝 Extract Text (PDF/DOCX/TXT)
    ↓
✂️  Split into Chunks (1000 chars, 200 overlap)
    ↓
🔢 Create Embeddings (OpenAI text-embedding-3-small)
    ↓
🗄️  Store in ChromaDB (vector store) + Keyword index
    ↓
🔍 Semantic Search (on user query)
    ↓
🧠 Generate Response (GPT-3.5-turbo + context)
    ↓
✨ Personalized Answer to User
```

**Offline Mode:** If OpenAI API key is not set, the app falls back to:
1. Keyword-based search in uploaded documents
2. Built-in comprehensive DIP Diet knowledge base
3. Rule-based response generation

---

## 🔐 Authentication

- **First registered user** is automatically given admin privileges
- JWT tokens with 24-hour expiry
- Demo account: `demo@dipdiet.ai` / `demo123456`

---

## 📊 API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| POST | `/api/auth/register` | Register new user |
| POST | `/api/auth/login` | Login |
| GET | `/api/auth/me` | Current user info |
| GET/PUT | `/api/profile` | Get/Update user profile |
| POST | `/api/documents/upload` | Upload document |
| GET | `/api/documents` | List documents |
| DELETE | `/api/documents/{id}` | Delete document |
| POST | `/api/chat` | Send chat message |
| GET | `/api/chat/history` | Chat history |
| GET | `/api/meal-plan/generate` | Generate meal plan |
| POST | `/api/meal-plan/save` | Save meal plan |
| GET | `/api/food-search?q=` | Semantic food search |
| GET | `/api/admin/stats` | Admin statistics |
| GET | `/api/admin/users` | All users (admin only) |

---

## 🌿 DIP Diet Principles Covered

1. **Two-Meal System** — Lunch at 12 PM, Dinner at 8 PM
2. **Fruits First Protocol** — Min. 500g raw fruits at start of every meal
3. **Raw Vegetables Second** — Salad course with sprouts and nuts
4. **Small Cooked Portion Last** — Whole grains/legumes without oil
5. **No Dairy** — Complete elimination of milk products
6. **No Refined Foods** — No white rice, maida, sugar, or oil
7. **Water Therapy** — 3.5–4 litres of plain water daily
8. **Sunlight Protocol** — 30 min morning sunlight
9. **Diabetes Management** — Karela juice, fenugreek water protocol
10. **Weight Loss** — Natural calorie reduction via food quality

---

## 🛠️ Technology Stack

**Backend:**
- FastAPI (Python) — REST API
- SQLAlchemy + SQLite — Database
- ChromaDB — Vector store
- LangChain — RAG orchestration
- OpenAI API — Embeddings + GPT responses
- PyPDF + python-docx — Document parsing
- JWT (python-jose) — Authentication

**Frontend:**
- Pure HTML5, CSS3, Vanilla JavaScript
- No frameworks — zero build step
- Responsive CSS Grid & Flexbox
- Animated charts (SVG)
- Progressive enhancement

---

## 📝 License

Built for educational and healthcare guidance purposes.
Always consult a qualified healthcare professional before making significant dietary changes.

---

*DIP Diet AI Assistant — Empowering disciplined, intelligent healthy living.* 🌿
