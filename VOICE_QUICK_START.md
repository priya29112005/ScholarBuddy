# ScholarBuddy - Quick Start Guide (Voice Features)

## What's New? 🎤🔊

Your ScholarBuddy chatbot now has:

- ✅ **Voice Input** - Speak queries in any of 6 languages
- ✅ **Voice Output** - Hear responses in natural, clear voices
- ✅ **Smart Translation** - Automatic language conversion
- ✅ **Professional TTS** - Google Cloud Text-to-Speech for all Indian languages

## 5-Minute Setup

### 1. Get Google Cloud Credentials (5 mins)

```bash
# Get from Google Cloud Console
1. Go to console.cloud.google.com
2. Create project → Enable Text-to-Speech API
3. Create Service Account → Download JSON key
4. Set environment variable:
   setx GOOGLE_APPLICATION_CREDENTIALS "path/to/key.json"
```

### 2. Install & Run (2 mins)

```bash
python -m venv venv
.\venv\Scripts\activate
pip install -r requirements.txt
python Main_Api.py
```

### 3. Open & Use (1 min)

```
Go to http://localhost:5000/ui
Click 🎤 button → Speak → Hear response!
```

## How to Use

### Voice Input

1. Click **🎤** button
2. Speak clearly: "What are BCA fees?"
3. Message auto-submits

### Voice Output

1. Bot response plays automatically
2. Select language dropdown to change voice
3. Adjust system volume to control loudness

### Language Switching

```
Just pick from dropdown:
English → Hindi → Kannada → Tamil → Telugu → Malayalam
Voice input AND output switch instantly!
```

## Troubleshooting Quick Fixes

| Problem            | Fix                                    |
| ------------------ | -------------------------------------- |
| 🎤 No voice input  | Allow microphone permission in browser |
| 🔊 No voice output | Check Google Cloud credentials set     |
| Wrong language     | Select correct language in dropdown    |
| Browser hangs      | Clear browser cache (Ctrl+Shift+Del)   |
| "API Key not set"  | Run: `setx OPENAI_API_KEY "your_key"`  |

## Key Files Modified

```
✨ NEW FILES:
  └─ voice_module.py           (Google Cloud TTS integration)
  └─ voice.js                   (Web Speech API wrapper)
  └─ voice.css                  (Voice UI styling)
  └─ requirements.txt           (Python dependencies)
  └─ VOICE_SETUP.md            (Detailed setup guide)

📝 UPDATED FILES:
  └─ Main_Api.py               (Added /synthesize endpoint)
  └─ Templates/ui.html         (Integrated TTS fallback)
```

## API Keys Needed

```bash
# 1. OpenAI (for chat responses)
setx OPENAI_API_KEY "sk-..."

# 2. Google Cloud (for voice synthesis)
setx GOOGLE_APPLICATION_CREDENTIALS "C:\path\to\credentials.json"
```

## Features Breakdown

### Backend Endpoints

```
POST /chat                 → Chat (text or voice input)
POST /synthesize          → Voice synthesis (Google Cloud TTS)
POST /transcribe          → Placeholder for server-side STT
```

### Frontend Capabilities

```
Voice Input:  Web Speech API (Chrome, Edge, Safari)
Voice Output: Google Cloud TTS (high quality)
Languages:    6 Indian languages supported
```

## Performance Notes

- First TTS call: ~2 seconds (API warmup)
- Subsequent calls: ~500ms-1s
- Voice input: ~1-2 seconds (recognition + processing)
- Fully offline: Not possible (needs API for TTS)

## Supported Languages & Voice Samples

```
English (en):     "Tell me about courses"
Hindi (hi):       "कोर्स के बारे में बताएं"
Kannada (kn):     "ಕೋರ್ಸ್ ಬಗ್ಗೆ ತಿಳಿಸಿ"
Tamil (ta):       "பாடநெறிகள் பற்றி சொல்லுங்கள்"
Telugu (te):      "కోర్సుల గురించి చెప్పండి"
Malayalam (ml):   "കോഴ്സുകളെ കുറിച്ച് പറയുക"
```

## Browser Compatibility

| Browser | Voice Input | Voice Output | Status      |
| ------- | ----------- | ------------ | ----------- |
| Chrome  | ✅ Yes      | ✅ Yes       | **Best**    |
| Edge    | ✅ Yes      | ✅ Yes       | **Best**    |
| Firefox | ⚠️ Partial  | ✅ Yes       | Good        |
| Safari  | ✅ Yes      | ✅ Yes       | Good        |
| IE 11   | ❌ No       | ❌ No        | Unsupported |

## Testing Voice Features

### Test Voice Input

1. Click 🎤
2. Say: "Hello"
3. Should appear in text box

### Test Voice Output

1. Type: "Hello"
2. Send message
3. Should hear bot response

### Test Language Switching

1. Select "Hindi" from dropdown
2. Speak in Hindi or English
3. Response comes in Hindi

## Next Steps

1. ✅ Complete setup (see VOICE_SETUP.md)
2. ✅ Test voice input/output
3. ✅ Train for different accents
4. ⭐ Optional: Add more languages
5. 🚀 Deploy to production

## Common Questions

**Q: Can I use this offline?**
A: Voice synthesis needs Google Cloud API (internet required). Voice input can work with Web Speech API fallback.

**Q: Does it cost money?**
A: Google Cloud TTS has free tier (~500K requests/month). Beyond that, ~$16 per million characters.

**Q: Which language should I use?**
A: Web Speech API works best with native speakers. TTS works for any language you have credentials for.

**Q: Can I change the voice?**
A: Yes, modify `LANGUAGE_VOICE_MAP` in `voice_module.py` with different voice names from Google Cloud.

**Q: What if Google Cloud is down?**
A: Automatic fallback to browser Web Speech API for text-to-speech.

---

**Questions?** Check VOICE_SETUP.md for detailed troubleshooting!

**Happy chatting! 🎓🤖✨**
