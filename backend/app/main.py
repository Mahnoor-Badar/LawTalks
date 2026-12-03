
from typing import Optional

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field


app = FastAPI(
    title="LawTalks: Sarak Or Qanoon",
    description="Road accident legal information assistant for Punjab and Islamabad.",
    version="0.2.0",
)

# Allow the Flutter web app to communicate with this API.
app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "https://miniature-enigma-pjq6w4v9qq49h46p-8080.app.github.dev",
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)



class IncidentSubmission(BaseModel):
    jurisdiction: str
    location: str = Field(min_length=2, max_length=300)
    incident_date: str
    incident_time: str

    role: str
    other_role: Optional[str] = None
    accident_type: str
    description: str = Field(min_length=15, max_length=5000)

    injured: bool = False
    injury_details: Optional[str] = None
    fatality: bool = False
    property_damage: bool = False

    police_contacted: bool = False
    fir_registered: bool = False
    fir_details: Optional[str] = None
    hospital_visited: bool = False
    hospital_details: Optional[str] = None

    responsibility_disputed: bool = False
    immediate_danger: bool = False
    medical_help_needed: bool = False

    language: str = "urdish"


@app.get("/")
def home():
    return {
        "message": "Welcome to LawTalks API",
        "status": "running",
        "jurisdictions": [
            "Punjab",
            "Islamabad Capital Territory",
        ],
    }


@app.get("/health")
def health_check():
    return {"status": "healthy"}


@app.post("/api/incidents")
def submit_incident(incident: IncidentSubmission):
    return {
        "success": True,
        "message": "Incident information received and validated.",
        "incident": incident.model_dump(),
    }
