# 🤖 ADS Diagnosis Chatbot

**ADS Diagnosis Chatbot** is an AI-powered mobile health (mHealth) application built using Flutter and Firebase. It helps users identify and manage symptoms of **Anxiety**, **Depression**, and **Schizophrenia (ADS)** through interactive self-assessments, an emotional support chatbot, daily wellness tasks, journaling, Islamic mindfulness, motivational video content, and relaxing sound therapy.

---

## 📱 Features

- 🧠 **Mental Health Screeners**
  - PHQ-9 for Depression
  - GAD-7 for Anxiety
  - SCQ for Schizophrenia
  - Based on validated psychological inventories

- 🤖 **AI Chatbot (NLP-Powered)**
  - Provides CBT-style conversation
  - Detects emotional tone using BERT/GPT models
  - Responds with empathy and personalized support

- 📓 **Mood Journaling**
  - Daily self-reflection and thought tracking
  - Helps identify emotional patterns

- 🧘 **Mindfulness & Islamic Meditation**
  - Guided breathing exercises
  - Quranic verses (Dua, Ayat) for spiritual healing

- 📆 **Daily Wellness Tasks**
  - Task reminders with motivational quotes
  - Encourages consistency and resilience

- 🎥 **Motivational Videos**
  - Integrates YouTube API to fetch videos based on mood
  - Content for anxiety relief, positivity, and inspiration

- 🎵 **Relaxing Sound Therapy**
  - Nature sounds (rain, forest, waves)
  - High-frequency tones (alpha/beta/theta waves)
  - Playable during journaling, meditation, or chatting

- 🔐 **Privacy & Data Protection**
  - End-to-end encrypted storage (GDPR-compliant)
  - Anonymous user ID (no personal info stored)

- 🧑‍⚕️ **Doctor Consultation (Optional)**
  - Users are advised to seek help if high-risk symptoms are detected

---

## 🛠️ Tech Stack

| Component       | Technology                  |
|-----------------|------------------------------|
| Frontend        | Flutter (Dart)              |
| Backend         | Firebase (Auth, Firestore, Cloud Messaging) |
| AI/NLP          | BERT, GPT-3.5 (sentiment & intent detection) |
| Videos API      | YouTube Data API            |
| Audio Player    | audioplayers or just_audio  |
| Data Privacy    | AES encryption, GDPR compliance |

---

## 🚀 Getting Started

1. **Clone the Repository**
```bash
git clone https://github.com/arshiyakhan-a11y/ads-diagnosis-chatbot.git
cd ads-diagnosis-chatbot
