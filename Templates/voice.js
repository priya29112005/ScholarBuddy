/**
 * ScholarBuddy Voice Module
 * Handles Web Speech API for voice input and Web Audio API for voice output
 */

// =========================================================
// SPEECH RECOGNITION (Voice Input)
// =========================================================

const SpeechRecognition =
  window.SpeechRecognition || window.webkitSpeechRecognition;
let recognition = null;
let isListening = false;

if (SpeechRecognition) {
  recognition = new SpeechRecognition();
  recognition.continuous = false;
  recognition.interimResults = false;
  recognition.lang = "en-US";

  recognition.onstart = () => {
    isListening = true;
    updateMicrophoneButton(true);
  };

  recognition.onend = () => {
    isListening = false;
    updateMicrophoneButton(false);
  };

  recognition.onerror = (event) => {
    console.error("Speech recognition error:", event.error);
    showNotification(`Error: ${event.error}`, "error");
    isListening = false;
    updateMicrophoneButton(false);
  };

  recognition.onresult = (event) => {
    let transcript = "";
    for (let i = event.resultIndex; i < event.results.length; i++) {
      transcript += event.results[i][0].transcript;
    }

    if (transcript.trim()) {
      console.log("Recognized:", transcript);
      // Send the transcribed text to chat
      sendVoiceMessage(transcript);
    }
  };
} else {
  console.warn("Speech Recognition API not supported in this browser");
}

// =========================================================
// TEXT-TO-SPEECH (Voice Output)
// =========================================================

class VoiceSynthesizer {
  constructor() {
    this.isPlaying = false;
    this.audioContext = new (
      window.AudioContext || window.webkitAudioContext
    )();
  }

  async synthesize(text, language = "en") {
    try {
      this.isPlaying = true;
      updateSpeakerButton(true);

      const response = await fetch("/synthesize", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          text: text,
          language: language,
        }),
      });

      if (!response.ok) {
        throw new Error(`Server error: ${response.status}`);
      }

      const data = await response.json();

      if (data.success && data.audio) {
        await this.playAudio(data.audio);
      } else {
        throw new Error(data.error || "Unknown error");
      }
    } catch (error) {
      console.error("Voice synthesis error:", error);
      showNotification(`Voice error: ${error.message}`, "error");
    } finally {
      this.isPlaying = false;
      updateSpeakerButton(false);
    }
  }

  async playAudio(audioBase64) {
    return new Promise((resolve, reject) => {
      try {
        const binaryString = atob(audioBase64);
        const bytes = new Uint8Array(binaryString.length);
        for (let i = 0; i < binaryString.length; i++) {
          bytes[i] = binaryString.charCodeAt(i);
        }

        const audioBuffer = bytes.buffer;
        const audio = new Audio();
        const blob = new Blob([audioBuffer], { type: "audio/mp3" });
        const url = URL.createObjectURL(blob);
        audio.src = url;

        audio.onended = () => {
          URL.revokeObjectURL(url);
          resolve();
        };

        audio.onerror = () => {
          URL.revokeObjectURL(url);
          reject(new Error("Audio playback failed"));
        };

        audio.play().catch(reject);
      } catch (error) {
        reject(error);
      }
    });
  }
}

const voiceSynthesizer = new VoiceSynthesizer();

// =========================================================
// VOICE CONTROL FUNCTIONS
// =========================================================

function toggleMicrophone() {
  if (!recognition) {
    showNotification("Speech recognition not supported", "error");
    return;
  }

  if (isListening) {
    recognition.stop();
  } else {
    const language = document.getElementById("language-select")?.value || "en";
    const langCode = getLanguageCode(language);
    recognition.lang = langCode;
    recognition.start();
  }
}

function getLanguageCode(language) {
  const langMap = {
    en: "en-US",
    hi: "hi-IN",
    ta: "ta-IN",
    te: "te-IN",
    kn: "kn-IN",
    ml: "ml-IN",
  };
  return langMap[language] || "en-US";
}

function sendVoiceMessage(transcript) {
  const inputField = document.getElementById("user-input");
  if (inputField) {
    inputField.value = transcript;
    sendMessage();
  }
}

function toggleSpeaker() {
  // Will be used for muting/unmuting voice output
  const speakerButton = document.getElementById("speaker-btn");
  if (speakerButton) {
    speakerButton.classList.toggle("muted");
  }
}

function updateMicrophoneButton(isActive) {
  const micButton = document.getElementById("mic-btn");
  if (micButton) {
    if (isActive) {
      micButton.classList.add("recording");
      micButton.innerHTML = '<i class="fas fa-microphone"></i> Listening...';
    } else {
      micButton.classList.remove("recording");
      micButton.innerHTML = '<i class="fas fa-microphone"></i> Voice';
    }
  }
}

function updateSpeakerButton(isPlaying) {
  const speakerButton = document.getElementById("speaker-btn");
  if (speakerButton) {
    if (isPlaying) {
      speakerButton.classList.add("playing");
    } else {
      speakerButton.classList.remove("playing");
    }
  }
}

function showNotification(message, type = "info") {
  console.log(`[${type.toUpperCase()}] ${message}`);
  // You can enhance this with UI toast notifications
  if (type === "error") {
    console.error(message);
  }
}

// =========================================================
// VOICE SETTINGS
// =========================================================

function setVoiceLanguage(language) {
  const langCode = getLanguageCode(language);
  if (recognition) {
    recognition.lang = langCode;
  }
}

function getVoiceStatus() {
  return {
    voiceInputSupported: !!recognition,
    voiceOutputEnabled: !!voiceSynthesizer,
    isListening: isListening,
    isPlaying: voiceSynthesizer.isPlaying,
  };
}
