
import logging
import os
from typing import Optional

import firebase_admin
from firebase_admin import credentials, firestore
from google.cloud.firestore_v1 import SERVER_TIMESTAMP

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field


logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)


app = FastAPI(
    title="LawTalks: Sarak Or Qanoon",
    description="Road accident legal information assistant for Punjab and Islamabad.",
    version="0.3.0",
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


def get_firestore_client():
    try:
        firebase_admin.get_app()
    except ValueError:
        credential_path = os.getenv("FIREBASE_CREDENTIALS_PATH")
        if not credential_path:
            raise RuntimeError("Firebase credentials are not configured.")

        cred = credentials.Certificate(credential_path)
        firebase_admin.initialize_app(cred)

    return firestore.client()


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
    try:
        db = get_firestore_client()

        incident_data = incident.model_dump()
        incident_data["created_at"] = SERVER_TIMESTAMP

        document_ref = db.collection("incidents").document()
        document_ref.set(incident_data)

        logger.info("Incident saved successfully: %s", document_ref.id)

        return {
            "success": True,
            "message": "Incident information saved successfully.",
            "incident_id": document_ref.id,
        }

    except Exception:
        logger.exception("Failed to save incident to Firestore.")

        raise HTTPException(
            status_code=503,
            detail="Unable to save incident right now. Please try again later.",
        )
