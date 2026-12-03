try:
    from app.main import get_firestore_client
except ModuleNotFoundError:
    from main import get_firestore_client

def get_incident_context(incident_id: str) -> dict:
    """Retrieve a submitted road accident report from Firestore using its document ID."""

    incident_id = incident_id.strip()

    if not incident_id or len(incident_id) > 150:
        return {"status": "error", "message": "Invalid incident ID."}

    try:
        db = get_firestore_client()
        document = db.collection("incidents").document(incident_id).get()

        if not document.exists:
            return {
                "status": "not_found",
                "message": "No incident report was found with this ID.",
            }

        data = document.to_dict() or {}

        allowed_fields = [
            "jurisdiction",
            "location",
            "incident_date",
            "incident_time",
            "role",
            "other_role",
            "accident_type",
            "description",
            "injured",
            "injury_details",
            "fatality",
            "property_damage",
            "police_contacted",
            "fir_registered",
            "fir_details",
            "hospital_visited",
            "hospital_details",
            "responsibility_disputed",
            "immediate_danger",
            "medical_help_needed",
            "language",
        ]

        return {
            "status": "success",
            "incident_id": document.id,
            "incident": {
                field: data[field]
                for field in allowed_fields
                if field in data
            },
        }

    except Exception:
        return {
            "status": "error",
            "message": "Unable to retrieve the incident report.",
        }
