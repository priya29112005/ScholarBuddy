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
        language = data.get("language", "en")

        # Exit Command
        if user_input.lower() in ["exit", "quit"]:

            return jsonify({
                "response": "Thank You For Chatting With Me. Goodbye!"
            })

        # Clean User Input
        user_input = preprocess_input(user_input)

        # Translate to English
        translated_input = translator.translate(
            user_input,
            src=language,
            dest="en"
        ).text

        print(f"👤 User Query: {translated_input}")

        # =================================================
        # DATABASE RESPONSE
        # =================================================

        db_response = get_answer_from_db(translated_input)

        if db_response:

            translated_response = translator.translate(
                db_response,
                src="en",
                dest=language
            ).text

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
            translated_response = translator.translate(
                ai_text,
                src="en",
                dest=language
            ).text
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

            translated_response = translator.translate(
                web_response,
                src="en",
                dest=language
            ).text

            return jsonify({
                "response": translated_response
            })

        # =================================================
        # DEFAULT RESPONSE
        # =================================================

        return jsonify({
            "response": (
                "Sorry, I couldn't find the answer. "
                "Please try rephrasing your question."
            )
        })

    except Exception as e:

        print(f"❌ Server Error: {e}")

        return jsonify({
            "response": "Server error occurred. Please try again later."
        })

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