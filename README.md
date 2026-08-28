# SAARTHI — AI-Assisted Reading Coach for Indic Languages

> **A personalized reading tutor for dyslexic learners in Indic scripts (demonstrated in Hindi / Devanagari).**

---

## 🌐 Live Web Deployment & Demo Video

- **Live Firebase Hosting App:** [https://saarthi-ai-2026.web.app](https://saarthi-ai-2026.web.app)
- **Live GitHub Pages App:** [https://afkpiyush.github.io/saarthi-ai/](https://afkpiyush.github.io/saarthi-ai/)
- **GitHub Repository:** [https://github.com/afkpiyush/saarthi-ai](https://github.com/afkpiyush/saarthi-ai)
- **Local Submission Video:** [saarthi_demo_video.webp](file:///c:/Users/piyus/Desktop/hackathon%202/saarthi_demo_video.webp)

![Saarthi Submission Demo Video](file:///C:/Users/piyus/.gemini/antigravity-ide/brain/069ae025-43c7-4d31-91da-df4192ac1eb2/saarthi_hackathon_submission_demo_1787955670794.webp)

---

## 🌟 The Core Innovation

```
CHILD READS
    ↓
SAARTHI LISTENS (Silero VAD + IndicConformer)
    ↓
AI ANALYZES (Forced Alignment & IndicBERT Scorer)
    ↓
DIFFICULTY / HESITATION DETECTED ("विद्यालय")
    ↓
INTERFACE ADAPTS (Shirorekha Micro-breaks + Syllable Isolation: "वि · द्या · ल · य")
    ↓
PHONETIC HELP PROVIDED (Indic-Parler TTS Audio Scaffolding)
    ↓
CHILD RETRIES INDEPENDENTLY
    ↓
PROGRESS IMPROVES (+10 Reading Points, DALI / NIPUN Bharat Tracked)
```

---

## 🚀 Key Features

1. **Accessible Devanagari Typography & Adaptive Morphing:**
   - Dynamically transforms dense conjunct clusters (like `"विद्यालय"`) into visually separated grapheme units (`वि · द्या · ल · य`).
   - Renders **Shirorekha Micro-breaks** (headline segmentation) to eliminate visual crowding for dyslexic readers.

2. **Phonetic Audio Scaffolding:**
   - Tap-to-hear pronunciation for individual phonemes/syllables and complete words.
   - Built on an `Indic-Parler TTS` architecture abstraction with multi-speed educational playback (`0.75x`, `1.0x`, `1.25x`).

3. **Real-Time AI Insight HUD:**
   - Visualizes live pipeline states: `VOICE IN → SILERO VAD → INDIC CONFORMER → CTC ALIGNMENT → INDICBERT SCORER`.
   - Flags orthographic challenges (e.g. Pre-consonant short *i* matra inversion, conjunct ligatures).

4. **AI Explainability Diagnostic Card ("WHY WAS THIS WORD FLAGGED?"):**
   - Explains exact orthographic and phoneme mismatch bottlenecks to judges and educators.

5. **3 Interactive Demo Scenarios:**
   - **Scenario A:** Fluent Reading
   - **Scenario B:** Hesitation Pause (2.4s pause)
   - **Scenario C:** Pronunciation Mismatch (Hero Hackathon Demo)

6. **Parent & Educator Insight Dashboard:**
   - Tracks most challenging Devanagari words (`1. विद्यालय`, `2. पुस्तकालय`, `3. महत्वपूर्ण`), CWPM speed, and recommended focus practice lessons.

7. **DALI & NIPUN Bharat Evaluation Framework:**
   - Tracks 4 core DALI diagnostic dimensions: Phonological Awareness, Decoding & Fluency, Rapid Automized Naming (RAN), and Comprehension.

8. **Privacy-First Edge Architecture:**
   - Designed for local on-device quantized neural inference (4-bit INT IndicConformer + Silero VAD) to guarantee child voice privacy.

---

## 🏃 How to Run Locally

### Run in Web Browser:
```bash
flutter run -d chrome
```

### Run on Windows Desktop:
```bash
flutter run -d windows
```

### Serve Built Bundle:
```bash
npx serve build/web -l 3000
```
