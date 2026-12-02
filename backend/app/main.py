from fastapi import FastAPI

app = FastAPI(
    title="LawTalks: Sarak Or Qanoon",
    description="AI-powered road accident legal information assistant for Punjab and Islamabad.",
    version="0.1.0",
)


@app.get("/")
def home():
    return {
        "message": "Welcome to LawTalks API",
        "status": "running",
        "jurisdictions": [
            "Punjab",
            "Islamabad Capital Territory"
        ]
    }


@app.get("/health")
def health_check():
    return {"status": "healthy"}