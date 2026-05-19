import sqlite3
import os
import requests

from flask import Flask, render_template, request, jsonify

# =========================================================
# OPENAI IMPORT
# =========================================================

import openai

# =========================================================
# TRANSLATOR IMPORT
# =========================================================

try:
    from googletrans import Translator

except Exception:

    # Fallback Translator
    class Translator:

        def __init__(self):
            pass

        def translate(self, text, src='auto', dest='en'):

            class _R:
                def __init__(self, t):
                    self.text = t

            return _R(text)

# =========================================================
# VOICE MODULE IMPORT
# =========================================================

try:
    from voice_module import text_to_speech, validate_language_code
    VOICE_ENABLED = True
except Exception as e:
    print(f"⚠️  Voice module not available: {e}")
    VOICE_ENABLED = False

# =========================================================
# OPENAI API CONFIGURATION
# =========================================================

openai_api_key = os.getenv("OPENAI_API_KEY")

if not openai_api_key:

    raise ValueError(
        "❌ OpenAI API Key is not set.\n"
        "Set API key using:\n"
        "setx OPENAI_API_KEY \"YOUR_OPENAI_API_KEY\""
    )

# Initialize OpenAI Client
openai.api_key = openai_api_key

print("✅ OpenAI Connected Successfully")

# =========================================================
# FLASK APP
# =========================================================

app = Flask(__name__)

# =========================================================
# TRANSLATOR OBJECT
# =========================================================

translator = Translator()

SUPPORTED_LANGUAGES = {
    "en": "English",
    "hi": "Hindi",
    "kn": "Kannada",
    "ta": "Tamil",
    "te": "Telugu",
    "ml": "Malayalam",
}


def translate_text(text, src="auto", dest="en"):
    if not text:
        return text

    if src == dest:
        return text

    try:
        translated = translator.translate(text, src=src, dest=dest)
        return translated.text if hasattr(translated, "text") else text
    except Exception as e:
        print(f"Translation error ({src} -> {dest}): {e}")
        return text


def normalize_language_code(code):
    if not code:
        return "en"

    code = code.lower().strip()
    return code if code in SUPPORTED_LANGUAGES else "en"


def get_language_name(code):
    return SUPPORTED_LANGUAGES.get(code, "English")

# =========================================================
# DATABASE CONNECTION
# =========================================================

def connect_to_database():

    return sqlite3.connect("college.db")

# =========================================================
# GET ANSWER FROM DATABASE
# =========================================================

def get_answer_from_db(user_input):

    conn = connect_to_database()

    cursor = conn.cursor()

    lower_input = user_input.lower()

    # Exact Match Query
    cursor.execute(
        """
        SELECT answer
        FROM college_queries
        WHERE LOWER(question) = ?
        """,
        (lower_input,)
    )

    result = cursor.fetchone()

    if result:

        conn.close()

        return result[0]

    # Fetch Course Names
    cursor.execute("SELECT id, name FROM courses")

    courses = cursor.fetchall()

    matched_course_id = None

    for course_id, course_name in courses:

        if course_name.lower() in lower_input:

            matched_course_id = course_id
            break

    keywords = [
        "fee",
        "fees",
        "structure",
        "cost",
        "charge",
        "tuition",
        "semester",
        "hostel"
    ]

    # Fee Related Search
    if matched_course_id:

        for keyword in keywords:

            if keyword in lower_input:

                cursor.execute(
                    """
                    SELECT answer
                    FROM college_queries
                    WHERE course_id = ?
                    AND question LIKE ?
                    """,
                    (matched_course_id, f"%{keyword}%")
                )

                result = cursor.fetchone()

                if result:

                    conn.close()

                    return result[0]

    conn.close()

    return None

# =========================================================
# PREPROCESS USER INPUT
# =========================================================

def preprocess_input(user_input):

    return user_input.strip()

# =========================================================
# WEB SEARCH FALLBACK
# =========================================================

def search_online(query):

    try:

        # Placeholder Search API
        search_url = f"https://api.searchengine.com/search?q={query}"

        response = requests.get(search_url)

        if response.status_code == 200:

            data = response.json()

            if "results" in data and len(data["results"]) > 0:

                return data["results"][0]["snippet"]

    except Exception as e:

        print(f"Web Search Error: {e}")

    return None

# =========================================================
# HOME ROUTE
# =========================================================

@app.route("/")
def home():

    return render_template("home.html")

# =========================================================
# UI ROUTE
# =========================================================

@app.route("/ui")
def ui():

    return render_template("ui.html")

# =========================================================
# ABOUT ROUTE
# =========================================================

@app.route("/about")
def about():

    return render_template("about.html")

# =========================================================
# SERVICES ROUTE
# =========================================================

@app.route("/services")
def services():

    return render_template("services.html")

# =========================================================
# CHATBOT ROUTE
# =========================================================

@app.route("/chat", methods=["POST"])
def chat():

    try:

        data = request.get_json()

        user_input = data.get("query", "")
        language = normalize_language_code(data.get("language", "en"))

        # Exit Command
        if user_input.lower() in ["exit", "quit"]:
            goodbye_text = translate_text(
                "Thank You For Chatting With Me. Goodbye!",
                src="en",
                dest=language,
            )
            return jsonify({
                "response": goodbye_text
            })

        # Clean User Input
        user_input = preprocess_input(user_input)

        # Translate user input into English for processing
        translated_input = translate_text(
            user_input,
            src=language,
            dest="en"
        )

        print(f"👤 User Query: {translated_input} (original language: {language})")

        # =================================================
        # DATABASE RESPONSE
        # =================================================

        db_response = get_answer_from_db(translated_input)

        if db_response:

            translated_response = translate_text(
                db_response,
                src="en",
                dest=language
            )

            return jsonify({
                "response": translated_response
            })

        # =================================================
        # OPENAI RESPONSE
        # =================================================
        try:
            print("🤖 Calling OpenAI...")
            completion = openai.ChatCompletion.create(
                model="gpt-3.5-turbo",
                messages=[
                    {
                        "role": "system",
                        "content": (
                            "You are an AI-powered college assistant chatbot. "
                            "Answer student questions politely and accurately."
                        )
                    },
                    {
                        "role": "user",
                        "content": translated_input
                    }
                ],
                temperature=0.7,
                max_tokens=500
            )
            ai_text = completion.choices[0].message["content"]
            translated_response = translate_text(
                ai_text,
                src="en",
                dest=language
            )
            return jsonify({
                "response": translated_response
            })
        except Exception as ai_error:

            print(f"❌ OpenAI Error: {ai_error}")

        # =================================================
        # WEB SEARCH FALLBACK
        # =================================================

        web_response = search_online(translated_input)

        if web_response:

            translated_response = translate_text(
                web_response,
                src="en",
                dest=language
            )

            return jsonify({
                "response": translated_response
            })

        # =================================================
        # DEFAULT RESPONSE
        # =================================================

        default_text = translate_text(
            "Sorry, I couldn't find the answer. Please try rephrasing your question.",
            src="en",
            dest=language,
        )

        return jsonify({
            "response": default_text
        })

    except Exception as e:

        print(f"❌ Server Error: {e}")

        error_text = translate_text(
            "Server error occurred. Please try again later.",
            src="en",
            dest=normalize_language_code(request.json.get("language", "en") if request.json else "en"),
        )

        return jsonify({
            "response": error_text
        })

# =========================================================
# TEXT-TO-SPEECH ROUTE (Voice Output)
# =========================================================

@app.route("/synthesize", methods=["POST"])
def synthesize():
    """
    Convert text to speech in the specified language
    Request: { "text": "Hello", "language": "en" }
    Response: { "audio": "base64_encoded_audio", "success": true }
    """
    try:
        if not VOICE_ENABLED:
            return jsonify({
                "success": False,
                "error": "Voice synthesis is not enabled. Install google-cloud-texttospeech.",
                "audio": None
            }), 503

        data = request.get_json()
        text = data.get("text", "")
        language = normalize_language_code(data.get("language", "en"))

        if not text:
            return jsonify({
                "success": False,
                "error": "Text is required",
                "audio": None
            }), 400

        print(f"🔊 Synthesizing speech: {text[:50]}... ({language})")
        
        result = text_to_speech(text, language)
        
        return jsonify(result)

    except Exception as e:
        print(f"❌ TTS Error: {e}")
        return jsonify({
            "success": False,
            "error": str(e),
            "audio": None
        }), 500

# =========================================================
# SPEECH-TO-TEXT ROUTE (Voice Input) - For future cloud integration
# =========================================================

@app.route("/transcribe", methods=["POST"])
def transcribe():
    """
    Placeholder for server-side transcription
    Note: We're using Web Speech API (client-side) for now
    """
    try:
        if 'audio' not in request.files:
            return jsonify({
                "success": False,
                "text": None,
                "error": "No audio file provided"
            }), 400

        audio_file = request.files['audio']
        language = normalize_language_code(request.form.get("language", "en"))

        print(f"🎤 Transcribing audio ({language})...")
        
        # TODO: Implement server-side transcription with Google Cloud Speech-to-Text
        # For now, Web Speech API handles this client-side
        
        return jsonify({
            "success": False,
            "text": None,
            "error": "Server-side transcription not yet implemented. Using Web Speech API instead."
        }), 501

    except Exception as e:
        print(f"❌ Transcription Error: {e}")
        return jsonify({
            "success": False,
            "text": None,
            "error": str(e)
        }), 500

# =========================================================
# MAIN FUNCTION
# =========================================================

if __name__ == "__main__":

    app.run(
        host="0.0.0.0",
        port=5000,
        debug=True,
        use_reloader=False
    )