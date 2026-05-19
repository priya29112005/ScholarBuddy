"""
ScholarBuddy Voice Module
Handles Text-to-Speech and Speech-to-Text processing
"""

import os
import io
from google.cloud import texttospeech
import base64

# =========================================================
# TEXT-TO-SPEECH CONFIGURATION
# =========================================================

# Language code mapping for Google Cloud TTS
LANGUAGE_VOICE_MAP = {
    "en": {
        "lang_code": "en-US",
        "voice_name": "en-US-Neural2-C",
        "ssml_gender": texttospeech.SsmlVoiceGender.FEMALE,
    },
    "hi": {
        "lang_code": "hi-IN",
        "voice_name": "hi-IN-Neural2-A",
        "ssml_gender": texttospeech.SsmlVoiceGender.FEMALE,
    },
    "ta": {
        "lang_code": "ta-IN",
        "voice_name": "ta-IN-Standard-A",
        "ssml_gender": texttospeech.SsmlVoiceGender.FEMALE,
    },
    "te": {
        "lang_code": "te-IN",
        "voice_name": "te-IN-Standard-A",
        "ssml_gender": texttospeech.SsmlVoiceGender.FEMALE,
    },
    "kn": {
        "lang_code": "kn-IN",
        "voice_name": "kn-IN-Standard-A",
        "ssml_gender": texttospeech.SsmlVoiceGender.FEMALE,
    },
    "ml": {
        "lang_code": "ml-IN",
        "voice_name": "ml-IN-Standard-A",
        "ssml_gender": texttospeech.SsmlVoiceGender.FEMALE,
    },
}

# Initialize TTS client
try:
    tts_client = texttospeech.TextToSpeechClient()
    print("✅ Google Cloud TTS Client Initialized")
except Exception as e:
    print(f"⚠️  Google Cloud TTS Client Error: {e}")
    print("   Set GOOGLE_APPLICATION_CREDENTIALS environment variable with your JSON key file path")
    tts_client = None


def text_to_speech(text, language_code="en"):
    """
    Convert text to speech using Google Cloud Text-to-Speech API
    
    Args:
        text (str): Text to convert to speech
        language_code (str): Language code (en, hi, ta, te, kn, ml)
    
    Returns:
        dict: Contains audio content (base64) or error message
    """
    
    if not tts_client:
        return {
            "error": "TTS client not initialized",
            "audio": None
        }
    
    if not text or len(text.strip()) == 0:
        return {
            "error": "Text is empty",
            "audio": None
        }
    
    # Validate language code
    if language_code not in LANGUAGE_VOICE_MAP:
        language_code = "en"
    
    try:
        voice_config = LANGUAGE_VOICE_MAP[language_code]
        
        # Prepare synthesis input
        synthesis_input = texttospeech.SynthesisInput(text=text)
        
        # Select voice settings
        voice = texttospeech.VoiceSelectionParams(
            language_code=voice_config["lang_code"],
            name=voice_config["voice_name"],
            ssml_gender=voice_config["ssml_gender"],
        )
        
        # Select audio format
        audio_config = texttospeech.AudioConfig(
            audio_encoding=texttospeech.AudioEncoding.MP3,
            pitch=0,
            speaking_rate=1.0,
        )
        
        # Perform TTS synthesis
        response = tts_client.synthesize_speech(
            input=synthesis_input,
            voice=voice,
            audio_config=audio_config,
        )
        
        # Encode audio to base64 for JSON transmission
        audio_base64 = base64.b64encode(response.audio_content).decode('utf-8')
        
        return {
            "success": True,
            "audio": audio_base64,
            "language": language_code,
            "error": None
        }
    
    except Exception as e:
        print(f"❌ TTS Error: {e}")
        return {
            "success": False,
            "audio": None,
            "error": str(e)
        }


def validate_language_code(code):
    """
    Validate and normalize language code
    
    Args:
        code (str): Language code to validate
    
    Returns:
        str: Valid language code (defaults to 'en')
    """
    if code in LANGUAGE_VOICE_MAP:
        return code
    return "en"


def get_supported_languages():
    """
    Get list of supported languages for voice synthesis
    
    Returns:
        dict: Language codes mapped to language names
    """
    return {
        "en": "English",
        "hi": "Hindi",
        "kn": "Kannada",
        "ta": "Tamil",
        "te": "Telugu",
        "ml": "Malayalam",
    }
