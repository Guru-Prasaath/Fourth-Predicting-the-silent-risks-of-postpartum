from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from google import genai
from twilio.rest import Client
import json
import re

app = FastAPI()

# --- CONFIGURATION ---
GEMINI_KEY = "REPLACED_FOR_SECURITY"
TWILIO_SID = "REPLACED_FOR_SECURITY"
TWILIO_TOKEN = "REPLACED_FOR_SECURITY"
TWILIO_PHONE = "REPLACED_FOR_SECURITY"
TARGET_PHONE = "REPLACED_FOR_SECURITY"

client = genai.Client(api_key=GEMINI_KEY)
try:
    twilio_client = Client(TWILIO_SID, TWILIO_TOKEN)
except:
    twilio_client = None

class VoiceLog(BaseModel):
    transcript: str

def send_village_alert(risk_level, ai_msg):
    if risk_level in ["MODERATE", "CRITICAL"] and twilio_client:
        message_body = f"✨ Fourth AI Village Alert: Your partner is showing {risk_level} recovery markers today. \n\nFourth's Guidance: {ai_msg}"
        try:
            twilio_client.messages.create(body=message_body, from_=TWILIO_PHONE, to=TARGET_PHONE)
            print(f"🚀 AGENTIC ACTION: SMS Alert sent!")
        except Exception as e:
            print(f"❌ SMS Failed: {e}")

@app.post("/analyze")
async def analyze_triage(log: VoiceLog):
    if not log.transcript:
        raise HTTPException(status_code=400, detail="Transcript is empty")

    print(f"\n--- 🎤 Received: {log.transcript} ---")

    # STRICT PROMPT: We tell the AI exactly which keys to use
    prompt = f"""
    You are 'Fourth', a warm and sisterly AI maternal health nurse. 
    Analyze this transcript: "{log.transcript}"
    
    You MUST return a JSON object with these EXACT keys:
    "ppe_risk_level": (Must be "LOW", "MODERATE", or "CRITICAL")
    "headache_detected": (true or false)
    "trigger_vision_test": (true or false)
    "ai_response_to_mother": (1-2 nurturing and actionable sentences)

    Example format:
    {{
        "ppe_risk_level": "LOW",
        "headache_detected": false,
        "trigger_vision_test": false,
        "ai_response_to_mother": "You're doing great, mama."
    }}
    
    Do not include any conversational text outside the JSON.
    """

    try:
        response = client.models.generate_content(
            model='gemini-2.0-flash', 
            contents=prompt
        )
        
        # 1. Extract JSON using Regex (This handles cases where Gemini adds extra text)
        raw_text = response.text.strip()
        json_match = re.search(r'\{.*\}', raw_text, re.DOTALL)
        
        if not json_match:
            print("❌ Error: No JSON found in AI response")
            raise Exception("Invalid AI Response Format")
            
        clean_json_str = json_match.group(0)
        ai_decision = json.loads(clean_json_str)

        # 2. Key Safety Check (Ensures Xcode never sees a 'KeyNotFound' error)
        required_keys = ["ppe_risk_level", "headache_detected", "trigger_vision_test", "ai_response_to_mother"]
        for key in required_keys:
            if key not in ai_decision:
                # Default fallback if Gemini misses a key
                if key == "ppe_risk_level": ai_decision[key] = "LOW"
                elif key == "ai_response_to_mother": ai_decision[key] = "I'm here for you, mama."
                else: ai_decision[key] = False

        # 3. Trigger Agentic Action
        send_village_alert(ai_decision['ppe_risk_level'], ai_decision['ai_response_to_mother'])
        
        print(f"✅ Final Decision Sent to iOS: {ai_decision}")
        return ai_decision

    except Exception as e:
        print(f"❌ Backend Error: {e}")
        return {
            "ppe_risk_level": "LOW",
            "headache_detected": False,
            "trigger_vision_test": False,
            "ai_response_to_mother": "I'm having a little trouble thinking right now, but I'm still here for you. Please try again in a moment."
        }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="127.0.0.1", port=8000)