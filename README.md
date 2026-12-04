# LawTalks — Sarak Or Qanoon

**An AI-powered legal information and assistance platform for Pakistan.**

LawTalks aims to make legal information more accessible through an AI-powered conversational assistant and structured reporting tools. The platform is designed to support users in understanding different areas of law, legal procedures, and relevant reporting processes.

Road accidents and traffic-related laws are an initial focus, but the long-term vision extends beyond road safety to other legal domains, including criminal law and related areas.

## Overview

Understanding the law and navigating legal procedures can be difficult, particularly for people who do not have easy access to reliable legal information.

LawTalks aims to bridge this gap by providing a conversational interface where users can ask legal questions, explore relevant information, and access structured assistance.

The platform is designed with an expandable architecture so that additional legal domains can be introduced over time.

## Scope and Legal Domains

LawTalks is not limited to road accidents or traffic laws. Its broader scope includes legal information and assistance across multiple areas, such as:

- **Traffic and Road Accident Laws:** Accident-related procedures, reporting guidance, and relevant legal information.
- **Criminal Law:** General information about criminal offences, legal procedures, and relevant rights.
- **Legal Procedures:** Explanations of general legal processes and available reporting channels.
- **Other Legal Domains:** Potential expansion into additional areas of Pakistani law as verified resources and capabilities are developed.

The initial implementation focuses on road accident-related assistance in Punjab and Islamabad. Additional legal domains represent the platform's broader vision and future scope, not necessarily completed features.

## Key Features

- **AI-Powered Legal Assistant:** Conversational assistance for legal and road accident-related questions.
- **Incident Reporting:** Structured collection of accident-related information.
- **Legal Information Access:** Designed to explain relevant laws, procedures, and legal concepts in accessible language.
- **Expandable Legal Scope:** Architecture intended to accommodate multiple legal domains.
- **REST API Backend:** FastAPI services for handling chat requests and incident submissions.
- **Firebase Integration:** Firestore-based storage for submitted incident records.

## Technology Stack

| Component | Technology |
|---|---|
| Frontend | Flutter |
| Backend | Python, FastAPI |
| AI Integration | Google Gemini, Google ADK |
| AI Infrastructure | Google Cloud Vertex AI |
| Database | Firebase Cloud Firestore |
| API Communication | REST API |
| Development Environment | GitHub Codespaces |

## System Architecture

```text
                   USER
                     |
                     v
              Flutter Web App
                     |
                     v
               FastAPI Backend
                 /         \
                /           \
               v             v
         Gemini AI        Firestore
         Assistant        Database
               |             |
               v             v
        Legal Information  Incident Records
        and Guidance       and Submissions
```

## Project Structure

```text
LawTalks/
│
├── frontend/
│   ├── lib/
│   │   └── main.dart
│   ├── web/
│   └── pubspec.yaml
│
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   └── agent/
│   │       ├── agent.py
│   │       └── tools.py
│   │
│   ├── requirements.txt
│   └── .venv/
│
└── README.md
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Python 3.10 or later
- Git
- Firebase project with Firestore enabled
- Google Cloud project with Vertex AI access

### 1. Clone the Repository

```bash
git clone https://github.com/Mahnoor-Badar/LawTalks.git
cd LawTalks
```

### 2. Set Up the Backend

```bash
cd backend
python -m venv .venv
```

Activate the virtual environment.

**Linux / GitHub Codespaces:**

```bash
source .venv/bin/activate
```

**Windows PowerShell:**

```powershell
.venv\Scripts\Activate.ps1
```

Install dependencies:

```bash
pip install -r requirements.txt
```

### 3. Configure Environment Variables

Configure Google Cloud Vertex AI credentials:

```bash
export GOOGLE_GENAI_USE_VERTEXAI=TRUE
export GOOGLE_CLOUD_PROJECT="YOUR_GOOGLE_CLOUD_PROJECT_ID"
export GOOGLE_CLOUD_LOCATION="global"
export GOOGLE_APPLICATION_CREDENTIALS="/path/to/service-account-key.json"
```

Configure Firebase credentials and Firestore access according to your Firebase project setup.

**Security:** Never commit service-account keys, API credentials, or other secrets to GitHub. Use environment variables or secure secret management.

### 4. Start the Backend

From the `backend` directory:

```bash
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

Health check:

```text
http://localhost:8000/health
```

### 5. Set Up the Flutter Frontend

Open another terminal:

```bash
cd frontend
flutter pub get
```

Run the web application:

```bash
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080 --base-href /
```

For a production web build:

```bash
flutter build web --release
```

The generated web application is placed in:

```text
frontend/build/web/
```

## API Endpoints

| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/health` | Check backend health |
| POST | `/api/chat` | Send a message to the AI assistant |
| POST | `/api/incidents` | Submit an incident report |

## Security and Limitations

LawTalks is an evolving project. It provides informational assistance and is not a substitute for a qualified lawyer, formal legal representation, or emergency services.

Important considerations:

- AI-generated legal information may be incomplete or inaccurate and should be independently verified.
- Legal responses should be grounded in applicable Pakistani laws and reliable sources.
- Authentication and role-based access control are not yet implemented.
- Current rate limiting uses in-memory storage.
- Production deployment requires additional privacy, security, reliability, and scalability measures.

For emergencies, contact the relevant local emergency services rather than relying on the AI assistant.

## Project Status

LawTalks is under active development. The initial implementation focuses on road accident-related assistance and structured incident reporting, while the broader platform vision covers multiple areas of Pakistani law.

Features should be considered complete only after end-to-end testing.

## Future Scope

- Expansion into criminal law and other legal domains.
- Integration of verified Pakistani legal resources and references.
- Improved legal research and source-backed responses.
- User authentication and secure accounts.
- Incident tracking and reporting history.
- Administrative tools for managing submissions.
- Enhanced privacy, access control, and production scalability.

## Contributors

Developed as a collaborative student project.

**Repository:** [Mahnoor-Badar/LawTalks](https://github.com/Mahnoor-Badar/LawTalks)

---

*LawTalks — Sarak Or Qanoon: Making legal information more accessible through technology.*
