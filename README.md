# ADS Diagnosis Chatbot

**ADS Diagnosis Chatbot** is an AI-powered mobile mental health application developed using Flutter and Firebase. The application focuses on supporting individuals experiencing symptoms associated with Anxiety, Depression, and Schizophrenia (ADS) through interactive self-assessments, an AI-powered chatbot, mood journaling, daily wellness activities, Islamic mindfulness, motivational videos, and relaxing sound therapy.

The system aims to promote mental health awareness, encourage self-reflection, and provide accessible emotional support.

---

## Features

### Mental Health Self-Assessments
- PHQ-9 for depression screening.
- GAD-7 for anxiety screening.
- SCQ for schizophrenia-related screening.
- Based on established psychological assessment questionnaires.
- Helps users understand symptoms and recognize when professional support may be appropriate.

### AI-Powered Chatbot
- Provides supportive, CBT-inspired conversations.
- Uses NLP and AI models for sentiment and intent detection.
- Generates empathetic and personalized responses.

### Mood Journaling
- Daily self-reflection and thought tracking.
- Helps identify emotional patterns.
- Encourages consistent journaling.

### Mindfulness and Islamic Meditation
- Guided breathing exercises.
- Quranic verses, duas, and ayat.
- Spiritual and mindfulness-based wellness activities.

### Daily Wellness Activities
- Daily tasks and reminders.
- Motivational quotes.
- Encourages healthy routines and consistency.

### Motivational Video Integration
- Integrates the YouTube Data API.
- Fetches motivational videos based on mood and interests.
- Provides content related to anxiety relief, positivity, and inspiration.

### Relaxing Sound Therapy
- Nature sounds, including rain, forests, and waves.
- Relaxing audio and frequency-based sound options.
- Audio playback during journaling, meditation, and chatbot interactions.

### Privacy and Data Protection
- Firebase authentication.
- Anonymous user identification where supported.
- Data protection and encryption mechanisms.

### Doctor Consultation
- Encourages users with concerning or high-risk screening results to seek professional help.
- Promotes consultation with qualified mental health professionals.

---

## Firebase Integration

### User Authentication

<p align="center">
  <img src="https://github.com/user-attachments/assets/b02241b4-7a73-4819-89b8-b4af90bfaa1d" width="380" alt="Firebase Signup">
  &nbsp;&nbsp;&nbsp;
  <img src="https://github.com/user-attachments/assets/5ce3ae09-61fe-4d09-aad9-fc1def1d03c2" width="380" alt="Firebase Login">
</p>

---

## Application Screenshots

<p align="center">
  <img src="https://github.com/user-attachments/assets/af0836bf-5e3f-4253-87cb-3753ce30d0c9" width="340" alt="Application Home Screen">
  &nbsp;&nbsp;&nbsp;
  <img src="https://github.com/user-attachments/assets/f375067c-7071-4899-a5db-5797020fe5c1" width="340" alt="Application Interface">
</p>

<p align="center">
  <img src="https://github.com/user-attachments/assets/7233845a-292e-463b-b06b-fc4e757a687c" width="340" alt="Mental Health Self Assessment">
  &nbsp;&nbsp;&nbsp;
  <img src="https://github.com/user-attachments/assets/327b1eaf-34ad-422f-a6ba-1727df2a7039" width="340" alt="Mood Recording">
</p>

<p align="center">
  <img src="https://github.com/user-attachments/assets/22d9bc44-74ef-4963-aa4e-feb8069c82e1" width="340" alt="Daily Wellness Tasks">
  &nbsp;&nbsp;&nbsp;
  <img src="https://github.com/user-attachments/assets/deee017e-edc3-4706-9994-fdbfb3551981" width="340" alt="Mental Health Blog">
</p>

<p align="center">
  <img src="https://github.com/user-attachments/assets/31009a32-9cda-4c21-b997-312336b7301e" width="340" alt="Doctor Consultation">
</p>

---

## Technology Stack

| Component | Technology |
|---|---|
| Frontend | Flutter (Dart) |
| Backend | Firebase |
| Authentication | Firebase Authentication |
| Database | Cloud Firestore |
| Notifications | Firebase Cloud Messaging |
| AI and NLP | BERT, GPT-3.5 |
| Video Integration | YouTube Data API |
| Audio Playback | audioplayers / just_audio |
| Data Protection | Encryption mechanisms |

---

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/arshiyakhan-a11y/ads-diagnosis-chatbot.git
cd ads-diagnosis-chatbot
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Firebase

- Create a Firebase project.
- Register your Android or iOS application.
- Configure Firebase for Flutter.
- Add the required Firebase configuration files.
- Enable the authentication and database services used by the application.

### 4. Run the Application

```bash
flutter run
```

Ensure that an Android emulator or physical device is connected.

---

## Evaluation Results

| Evaluation Metric | Result |
|---|---|
| Diagnostic Accuracy | 85% overall |
| Chatbot Response Time | Approximately 2 seconds |
| User Feedback | 60% rated the application Very Helpful |
| Load Testing | Up to 100 concurrent users |

*These figures should be retained only if supported by actual project testing and collected evaluation data. Screening performance should not be interpreted as clinical diagnostic accuracy.*

---

## Future Enhancements

- Multilingual support (Urdu and Punjabi).
- Offline functionality.
- Advanced AI-based mood prediction.
- Gamified wellness goals and progress tracking.
- Enhanced professional consultation support.

---

## Author

**Arshiya Khan**

GitHub: [arshiyakhan-a11y](https://github.com/arshiyakhan-a11y)

---

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

---

**Disclaimer:** This application is intended for mental health awareness, self-assessment, and emotional support. It does not provide medical diagnoses or replace professional evaluation, treatment, or emergency care.
