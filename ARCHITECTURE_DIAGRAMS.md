# ScholarBuddy Architecture & Data Flow Diagrams

## System Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                        ScholarBuddy System                           │
└─────────────────────────────────────────────────────────────────────┘

                            FRONTEND (Browser)
    ┌──────────────────────────────────────────────────────────────┐
    │  Templates/ui.html                                           │
    │  ├─ Chat Interface                                           │
    │  ├─ 🎤 Microphone Button (Voice Input)                      │
    │  ├─ 🔊 Speaker Button (Voice Output)                        │
    │  └─ Language Selector (6 languages)                         │
    │                                                               │
    │  JavaScript:                                                 │
    │  ├─ Web Speech API (Speech Recognition)                     │
    │  ├─ Fetch API (Backend Communication)                       │
    │  ├─ Web Audio API (Audio Playback)                          │
    │  └─ Templates/voice.js (Voice Control Logic)               │
    └──────────────────────────────────────────────────────────────┘
              ↓                                    ↓
          POST /chat                         POST /synthesize
          (Text + Lang)                      (Text + Lang)
              ↓                                    ↓
    ┌──────────────────────────────────────────────────────────────┐
    │                  BACKEND (Flask + Python)                    │
    │                                                               │
    │  Main_Api.py (Flask Application)                            │
    │  ├─ @app.route("/chat") - Chat endpoint                    │
    │  ├─ @app.route("/synthesize") - TTS endpoint               │
    │  ├─ @app.route("/transcribe") - STT placeholder            │
    │  └─ Helper functions                                         │
    │                                                               │
    │  voice_module.py (Voice Processing)                         │
    │  ├─ text_to_speech() - Google Cloud TTS                    │
    │  ├─ LANGUAGE_VOICE_MAP - Language configs                  │
    │  └─ validate_language_code() - Validation                  │
    │                                                               │
    │  Database Operations:                                        │
    │  ├─ Translation (Google Translate)                          │
    │  ├─ Query Database (SQLite)                                 │
    │  └─ OpenAI API calls                                        │
    └──────────────────────────────────────────────────────────────┘
        ↓              ↓              ↓              ↓
    Database    Google Cloud   Google Translate   OpenAI API
    (SQLite)    Text-to-Speech    API            ChatCompletion
    ├── college_queries
    ├── courses
    └── Other tables
```

## Voice Input Flow

```
┌─────────────────────────────────────────────────────────────────────┐
│                    VOICE INPUT FLOW (🎤)                             │
└─────────────────────────────────────────────────────────────────────┘

User Speaks Query
    │
    ↓ 🎙️ Web Speech API (Browser)
    │
    ├─ Speech Recognition starts listening
    ├─ Audio captured by microphone
    └─ Speech converted to text
    │
    ↓ Transcription Complete
    │
┌─────────────────────────────────────────┐
│ Example: User speaks in Hindi           │
│ "मुझे बीसीए की फीस बताएं"              │
│                 ↓                       │
│ Recognition Output: "मुझे बीसीए की"    │
│ "फीस बताएं"                            │
└─────────────────────────────────────────┘
    │
    ↓ Text inserted into input field
    │
    ↓ Message Auto-submitted
    │
    ┌─────────────────────────────────────┐
    │ POST /chat                          │
    │ {                                   │
    │   query: "मुझे बीसीए की फीस बताएं", │
    │   language: "hi"                    │
    │ }                                   │
    └─────────────────────────────────────┘
    │
    ↓ Processing starts (same as text chat)
```

## Voice Output Flow

```
┌─────────────────────────────────────────────────────────────────────┐
│                   VOICE OUTPUT FLOW (🔊)                             │
└─────────────────────────────────────────────────────────────────────┘

Bot Response Generated
│
├─ Example: "BCA की फीस 50,000 है।"
│
↓ Language Selected: Hindi (hi)
│
↓ POST /synthesize
│ {
│   text: "BCA की फीस 50,000 है।",
│   language: "hi"
│ }
│
↓ Backend: voice_module.py → text_to_speech()
│
├─ Google Cloud Text-to-Speech API Call
├─ Language: hi-IN (Hindi - India)
├─ Voice: hi-IN-Neural2-A (Female Neural Voice)
├─ Format: MP3
└─ Quality: Natural, Clear Pronunciation
│
↓ Response: Base64-encoded MP3 audio
│
┌───────────────────────────────────────┐
│ {                                     │
│   success: true,                      │
│   audio: "//NExAAR...base64...",     │
│   language: "hi",                     │
│   error: null                         │
│ }                                     │
└───────────────────────────────────────┘
│
↓ Frontend: Decode Base64 → Audio Blob
│
↓ Create Audio Element & Play
│
↓ User hears: "BCA की फीस 50,000 है।"
│ (in professional Hindi female voice)
│
↓ Playback complete
```

## Full Conversation Flow with Voice

```
┌─────────────────────────────────────────────────────────────────────┐
│           COMPLETE VOICE CONVERSATION FLOW                          │
└─────────────────────────────────────────────────────────────────────┘

STEP 1: User Initialization
    ┌─────────────────────┐
    │ Select Language:    │
    │ [ Hindi        ✓ ]  │  ← Dropdown selector
    │ [ English    ]      │
    │ [ Kannada    ]      │
    │ [ Tamil      ]      │
    │ [ Telugu     ]      │
    │ [ Malayalam  ]      │
    └─────────────────────┘

STEP 2: Voice Input
    ┌─────────────────────────────────┐
    │ Click 🎤 Microphone Button      │
    │ "मुझे बीसीए की फीस बताएं"        │
    │ (User speaks Hindi query)        │
    └─────────────────────────────────┘
              │
              ↓
    Web Speech API Recognition
    (hi-IN language setting)
              │
              ↓
    ┌─────────────────────────────────┐
    │ Transcribed Text:               │
    │ "मुझे बीसीए की फीस बताएं"        │
    │ Text box auto-filled             │
    └─────────────────────────────────┘

STEP 3: Backend Processing
    POST /chat {
        query: "मुझे बीसीए की फीस बताएं",
        language: "hi"
    }
              │
              ├─ Translate to English:
              │  "Tell me BCA fees"
              │
              ├─ Query Database:
              │  "SELECT * FROM college_queries WHERE course='BCA'"
              │
              └─ Response: "BCA fees are 50,000"
              │
              ├─ Translate to Hindi:
              │  "बीसीए की फीस 50,000 है।"
              │
              ↓ Response sent to frontend

STEP 4: Voice Output (TTS)
    POST /synthesize {
        text: "बीसीए की फीस 50,000 है।",
        language: "hi"
    }
              │
              ├─ Google Cloud TTS API
              ├─ Language: hi-IN
              ├─ Voice: Neural2-A (Female)
              ├─ Generates MP3 audio
              │
              ↓
    Response: { audio: "base64_mp3_data" }
              │
              ↓
    Frontend decodes & plays audio
              │
              ↓
    ┌─────────────────────────────────┐
    │ User hears:                     │
    │ "बीसीए की फीस 50,000 है।"        │
    │ (Professional Hindi voice)       │
    └─────────────────────────────────┘

STEP 5: Chat History
    ┌─────────────────────────────────┐
    │ Chat Box:                       │
    │                                 │
    │ 👤 (You)                        │
    │ मुझे बीसीए की फीस बताएं        │
    │                                 │
    │ 🤖 ScholarBuddy                 │
    │ बीसीए की फीस 50,000 है।        │
    │ [Shows as text + auto-plays]    │
    └─────────────────────────────────┘

STEP 6: Next Query
    User can either:
    ├─ Type another question
    ├─ Click 🎤 and speak again
    ├─ Change language in dropdown
    └─ Continue conversation
```

## Language Processing Pipeline

```
┌──────────────────────────────────────────────────────────────────┐
│              LANGUAGE PROCESSING PIPELINE                        │
└──────────────────────────────────────────────────────────────────┘

Input Language: User's chosen language (6 options)

Step 1: Input Normalization
    User Query (any language)
    │
    ├─ Validate language code
    ├─ Default to English if invalid
    └─ Set recognition/synthesis language
    │
    ↓

Step 2: Translation to English
    User Query (Hindi)
    │
    ├─ Google Translate API
    ├─ "मुझे बीसीए की फीस बताएं"
    └─ → "Tell me BCA fees"
    │
    ↓

Step 3: Processing
    English Query
    │
    ├─ Query Knowledge Base
    ├─ Call OpenAI/GPT
    └─ Get Response in English
    │
    ↓

Step 4: Response Translation
    English Response
    │
    ├─ Translate to target language
    ├─ "BCA fees are 50,000"
    └─ → "बीसीए की फीस 50,000 है।"
    │
    ↓

Step 5: Voice Synthesis
    Localized Response
    │
    ├─ Google Cloud TTS API
    ├─ Language: hi-IN
    ├─ Voice: hi-IN-Neural2-A
    └─ Format: MP3 (Base64)
    │
    ↓

Output: Voice Response
    User hears response in their language
    (Professional voice, clear pronunciation)

┌──────────────────────────────────────────────────────────────────┐
│ SUPPORTED LANGUAGES MAPPING                                      │
├──────────────────────────────────────────────────────────────────┤
│ Code │ Language  │ Input (STT)   │ Output (TTS)         │        │
├──────┼───────────┼───────────────┼──────────────────────┤        │
│ en   │ English   │ en-US         │ en-US-Neural2-C      │        │
│ hi   │ Hindi     │ hi-IN         │ hi-IN-Neural2-A      │        │
│ kn   │ Kannada   │ kn-IN         │ kn-IN-Standard-A     │        │
│ ta   │ Tamil     │ ta-IN         │ ta-IN-Standard-A     │        │
│ te   │ Telugu    │ te-IN         │ te-IN-Standard-A     │        │
│ ml   │ Malayalam │ ml-IN         │ ml-IN-Standard-A     │        │
└──────┴───────────┴───────────────┴──────────────────────┘        │
```

## Error Handling & Fallback Flow

```
┌──────────────────────────────────────────────────────────────────┐
│             ERROR HANDLING & FALLBACK MECHANISM                  │
└──────────────────────────────────────────────────────────────────┘

VOICE INPUT ERROR FLOW:
    User clicks 🎤
        │
        ├─ Check: Web Speech API supported?
        │   NO → Show error: "Browser not supported"
        │   YES ↓
        │
        ├─ Check: Microphone permission granted?
        │   NO → Request permission
        │   YES ↓
        │
        ├─ Start Speech Recognition
        │   ERROR → Show error & stop
        │   SUCCESS ↓
        │
        ├─ Process Speech
        │   NO MATCH → "Could not understand..."
        │   MATCH ↓
        │
        └─ Auto-submit query

VOICE OUTPUT ERROR FLOW:
    Backend generates response
        │
        ├─ Google Cloud TTS enabled?
        │   NO → Skip TTS, show text only
        │   YES ↓
        │
        ├─ Call /synthesize endpoint
        │   │
        │   ├─ GOOGLE_APPLICATION_CREDENTIALS set?
        │   │   NO → Error: "Credentials not configured"
        │   │   YES ↓
        │   │
        │   ├─ TTS API Call
        │   │   FAIL (network, rate limit) → Fallback
        │   │   SUCCESS ↓
        │   │
        │   └─ Return MP3 (Base64)
        │
        ├─ Frontend: Decode Base64
        │   FAIL → Try Web Speech API fallback
        │   SUCCESS ↓
        │
        ├─ Create Audio Element
        │   FAIL → Show text, skip audio
        │   SUCCESS ↓
        │
        └─ Play Audio
            FAIL → Show error message
            SUCCESS → Audio playing

FALLBACK MECHANISMS:
    1. Google Cloud TTS fails
       └─ Fallback: Web Speech API (browser native)
    2. Web Speech API unavailable
       └─ Fallback: Show text response only
    3. Network error during synthesis
       └─ Retry with exponential backoff
    4. Audio playback fails
       └─ Show user-friendly error message
```

## Technology Stack Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                    TECHNOLOGY STACK                             │
└─────────────────────────────────────────────────────────────────┘

FRONTEND
┌─────────────────────────────────────┐
│ HTML5 / CSS3 / JavaScript ES6+      │
├─────────────────────────────────────┤
│ Web APIs:                           │
│ ├─ Web Speech API                   │
│ │  (Speech Recognition)             │
│ ├─ Web Audio API                    │
│ │  (Audio Playback)                 │
│ ├─ Fetch API                        │
│ │  (HTTP Requests)                  │
│ ├─ MediaRecorder API                │
│ │  (Audio Recording)                │
│ └─ AudioContext                     │
│    (Audio Processing)               │
└─────────────────────────────────────┘

BACKEND
┌─────────────────────────────────────┐
│ Python 3.8+                         │
├─────────────────────────────────────┤
│ Framework:                          │
│ └─ Flask 2.3.3                      │
│                                     │
│ Libraries:                          │
│ ├─ google-cloud-texttospeech       │
│ │  (TTS Processing)                │
│ ├─ google-cloud-speech             │
│ │  (STT - placeholder)              │
│ ├─ openai                           │
│ │  (Chat API)                       │
│ ├─ googletrans                      │
│ │  (Translation)                    │
│ └─ requests                         │
│    (HTTP Client)                    │
└─────────────────────────────────────┘

CLOUD SERVICES
┌─────────────────────────────────────┐
│ Google Cloud Platform               │
├─────────────────────────────────────┤
│ ├─ Text-to-Speech API              │
│ │  (Voice Synthesis)                │
│ ├─ Speech-to-Text API              │
│ │  (Voice Recognition - future)     │
│ ├─ Translation API                 │
│ │  (via googletrans library)        │
│ └─ Service Account Auth             │
│    (API Credentials)                │
│                                     │
│ OpenAI Platform                    │
├─────────────────────────────────────┤
│ ├─ GPT-3.5-turbo API               │
│ │  (Chat Responses)                 │
│ └─ API Key Auth                     │
│    (API Credentials)                │
└─────────────────────────────────────┘

DATABASE
┌─────────────────────────────────────┐
│ SQLite (college.db)                 │
├─────────────────────────────────────┤
│ Tables:                             │
│ ├─ college_queries (Q&A)           │
│ ├─ courses (Course info)           │
│ ├─ users (optional)                │
│ └─ Other domain-specific tables    │
└─────────────────────────────────────┘
```

---

**These diagrams show the complete architecture and flow of the enhanced ScholarBuddy voice system!** 🎤🔊
