# ScholarBuddy - AI Chatbot with Multilingual Voice Support

Enhanced AI Assistant for helping students with queries about fees, courses, and more. Now with **voice input** (speech-to-text), **voice output** (text-to-speech), and support for **6 languages**.

## ✨ New Features Added

### 1. **Voice Input (Speech-to-Text)**

- Use the 🎤 microphone button to speak your queries
- Powered by Web Speech API (built-in browser capability)
- Works in all 6 supported languages
- No external API keys needed
- Auto-sends transcribed text to chat

### 2. **Voice Output (Text-to-Speech)**

- Bot responses played as high-quality audio
- Powered by Google Cloud Text-to-Speech API
- Professional voice synthesis in all 6 languages
- Natural, clear pronunciation for Indian languages
- Fallback to browser-based speech synthesis if cloud TTS unavailable

### 3. **Multilingual Support (6 Languages)**

- English (en)
- Hindi (hi)
- Kannada (kn)
- Tamil (ta)
- Telugu (te)
- Malayalam (ml)

## 🚀 Installation & Setup

### Prerequisites

- Python 3.8 or higher
- Google Cloud Project with Text-to-Speech API enabled
- OpenAI API key
- Git

### Step 1: Clone/Navigate to Project

```bash
cd c:\Users\Priya\OneDrive\Desktop\ChatBot\ChatBot
```

### Step 2: Create Virtual Environment

```bash
python -m venv venv
.\venv\Scripts\activate
```

### Step 3: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Set Up API Keys

#### Option A: Environment Variables (Recommended)

```bash
# Windows Command Prompt
setx OPENAI_API_KEY "your_openai_api_key_here"
setx GOOGLE_APPLICATION_CREDENTIALS "path/to/your/service-account-key.json"

# Restart terminal after setting
```

#### Option B: .env File

Create a `.env` file in the project root:

```
OPENAI_API_KEY=your_openai_api_key_here
GOOGLE_APPLICATION_CREDENTIALS=/path/to/service-account-key.json
```

### Step 5: Google Cloud Setup (For Voice Synthesis)

1. **Create a Google Cloud Project**
   - Go to [Google Cloud Console](https://console.cloud.google.com/)
   - Create a new project or select existing

2. **Enable Text-to-Speech API**
   - In Cloud Console, search for "Text-to-Speech API"
   - Click "Enable"

3. **Create Service Account**
   - Go to "Service Accounts"
   - Create new service account
   - Grant role: "Editor" or "Cloud Text-to-Speech API Editor"
   - Create JSON key file

4. **Download & Set Key Path**
   ```bash
   # Save JSON file to your project
   # Set environment variable
   setx GOOGLE_APPLICATION_CREDENTIALS "C:\path\to\service-account-key.json"
   ```

### Step 6: Run the Application

```bash
python Main_Api.py
```

The app will start on `http://localhost:5000`

## 📖 Usage Guide

### Chat Interface (http://localhost:5000/ui)

#### Text Chat

1. Type your message in the input field
2. Click "Send" button or press Enter
3. Select desired language from dropdown

#### Voice Input

1. Click the **🎤 Microphone** button
2. Speak your query clearly
3. Wait for transcription
4. Message auto-sends

#### Voice Output

1. Enable voice in language dropdown
2. Bot responses automatically play as audio
3. Volume controlled by system settings
4. Can be muted/skipped anytime

### Language Selection

- Dropdown selector at bottom of chat interface
- Changes both input recognition and output synthesis language
- Available languages: English, Hindi, Kannada, Tamil, Telugu, Malayalam

## 🏗️ Architecture

### Backend (Flask - Python)

```
Main_Api.py              # Main Flask application
├── /chat               # Text/voice chat endpoint
├── /synthesize         # Text-to-Speech endpoint
└── /transcribe         # Speech-to-Text endpoint (placeholder)

voice_module.py         # Voice processing module
├── text_to_speech()    # Google Cloud TTS integration
├── validate_language_code()
└── LANGUAGE_VOICE_MAP  # Language-voice mappings

API.py                  # Gemini API integration (optional)
```

### Frontend (HTML/JavaScript)

```
Templates/
├── ui.html             # Main chat interface
├── voice.js            # Voice control functions
└── voice.css           # Voice UI styling

Templates/voice.js      # Web Speech API integration
├── SpeechRecognition   # Voice input handling
├── VoiceSynthesizer    # Voice playback
└── toggleMicrophone()
```

### Database

```
college.db              # SQLite database
├── college_queries     # Q&A knowledge base
├── courses             # Course information
└── [other tables]
```

## 📝 API Endpoints

### POST /chat

**Voice + Text Chat**

```json
Request: {
  "query": "What are the fees?",
  "language": "en"
}

Response: {
  "response": "The fees are..."
}
```

### POST /synthesize

**Text-to-Speech**

```json
Request: {
  "text": "Hello student",
  "language": "en"
}

Response: {
  "success": true,
  "audio": "base64_encoded_mp3_data",
  "language": "en",
  "error": null
}
```

### POST /transcribe

**Speech-to-Text** (Server-side placeholder - uses Web Speech API for now)

```json
Request: FormData with audio file

Response: {
  "success": false,
  "text": null,
  "error": "Server-side transcription not yet implemented"
}
```

## 🐛 Troubleshooting

### Voice Input Not Working

- ✅ Check browser supports Web Speech API (Chrome, Edge, Safari recommended)
- ✅ Grant microphone permission when prompted
- ✅ Check microphone is connected and working
- ✅ Ensure language selection matches your spoken language

### Voice Output Not Working

- ✅ Verify `GOOGLE_APPLICATION_CREDENTIALS` environment variable is set correctly
- ✅ Check Google Cloud TTS API is enabled in your project
- ✅ Ensure service account has "Text-to-Speech API" permission
- ✅ Check volume is not muted
- ✅ Try different browser (Chrome recommended for best compatibility)

### "TTS client not initialized"

- ❌ Google Cloud credentials missing or incorrect
- ✅ Solution: Re-run steps in "Google Cloud Setup" section
- ✅ Verify path to service account JSON file

### Translation Errors

- ✅ Check internet connection
- ✅ Google Translate API rate limits (may need paid API)
- ✅ Check language code is valid (en, hi, kn, ta, te, ml)

### OpenAI API Errors

- ✅ Verify OpenAI API key is valid
- ✅ Check API key has sufficient credits/quota
- ✅ Ensure key is for correct OpenAI organization

## 🔄 Voice Processing Flow

```
User Voice Input
    ↓
Web Speech API (Browser)
    ↓
Transcription → Text
    ↓
Translate to English
    ↓
Query Knowledge Base / OpenAI
    ↓
Response Text
    ↓
Translate to Selected Language
    ↓
Google Cloud TTS Synthesis
    ↓
MP3 Audio (Base64)
    ↓
Browser Audio Player
    ↓
User Hears Response
```

## 📊 Supported Languages & Voices

| Language  | Code | Voice            | Example              |
| --------- | ---- | ---------------- | -------------------- |
| English   | en   | en-US-Neural2-C  | "What are the fees?" |
| Hindi     | hi   | hi-IN-Neural2-A  | "शुल्क क्या हैं?"    |
| Kannada   | kn   | kn-IN-Standard-A | "ಶುಲ್ಕಗಳು ಏನು?"      |
| Tamil     | ta   | ta-IN-Standard-A | "கட்டணம் என்ன?"      |
| Telugu    | te   | te-IN-Standard-A | "ఫీజ్ ఏమిటి?"        |
| Malayalam | ml   | ml-IN-Standard-A | "ഫീസ് എന്ത്?"        |

## 🔐 Security Considerations

- ✅ Never commit API keys to git
- ✅ Use environment variables or `.env` files
- ✅ Keep `.env` in `.gitignore`
- ✅ Rotate service account keys regularly
- ✅ Use role-based access control in Google Cloud
- ✅ Monitor API usage for unusual activity

## 📈 Performance Tips

- Voice synthesis is cached by Google Cloud (repeating messages are faster)
- Use shorter messages for faster TTS processing
- Voice input works best with clear, distinct speech
- Use noise-canceling microphone for better transcription
- Consider using headphones for better audio quality

## 🚀 Future Enhancements

- [ ] Server-side Speech-to-Text with Google Cloud Speech API
- [ ] Voice activity detection (auto-record on speech)
- [ ] Conversation history with voice playback
- [ ] Custom voice preferences (pitch, speed, gender)
- [ ] Offline voice recognition (WASM-based)
- [ ] Real-time subtitle generation
- [ ] Audio compression for faster transmission
- [ ] Multi-speaker support

## 📞 Support

For issues or questions:

1. Check troubleshooting section above
2. Review console logs (F12 → Console tab)
3. Check Flask server terminal for errors
4. Verify all API keys are correctly set

## 📄 License

Copyright © 2026 ScholarBuddy. All rights reserved.
Registration No: U19CJ23S0054

## 🎓 About ScholarBuddy

ScholarBuddy is an AI-powered college assistant chatbot designed to help students with:

- Course information and details
- Fee structure and payment queries
- Admission requirements
- Campus activities and events
- General academic guidance

Now with voice capabilities for accessible, hands-free assistance in 6 Indian languages!

---

**Happy Chatting! 🎓🤖**
