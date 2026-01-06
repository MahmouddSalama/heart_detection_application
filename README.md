# ❤️ Heart Detection Application

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/firebase-%23039BE5.svg?style=for-the-badge&logo=firebase)](https://firebase.google.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

A machine learning-powered Flutter application that predicts the risk of heart disease based on various health parameters. The app features a clean UI, Firebase authentication, and integrates with a backend AI service for real-time predictions.

---

## 📖 Table of Contents
- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Installation](#-installation)
- [Configuration](#-configuration)
- [Usage](#-usage)
- [Contributing](#-contributing)
- [Author](#-author)
- [License](#-license)

---

## ✨ Features
- **User Authentication**: Secure Sign-In, Sign-Up, and Password Reset using Firebase Auth.
- **Heart Risk Prediction**: Predicts heart disease risk using 10 key health metrics:
  - Gender, Age, BPMeds, Prevalent Hypertension, Diabetes, Total Cholesterol, Systolic BP, Diastolic BP, BMI, and Glucose.
- **Real-time API Integration**: Connects to a Python-based Flask API hosting the ML model.
- **Modern UI/UX**: Intuitive design built with Google Fonts and custom widgets.

---

## 🛠️ Tech Stack
- **Frontend**: [Flutter](https://flutter.dev) (Dart)
- **Backend/Database**: [Firebase](https://firebase.google.com/) (Auth, Firestore)
- **ML Backend**: Python (Flask) [External]
- **State Management**: Stateful Widgets
- **Networking**: [http](https://pub.dev/packages/http)

---

## 📂 Project Structure
```bash
lib/
├── auth_screens/   # Authentication UI (Login, Register)
├── constants/      # App constants (Colors, Size config)
├── home_screen/    # Main heart detection UI
├── models/         # Data models (User, Form)
├── services/       # Logic (AI service, Firebase Auth)
├── splash_sceen/   # Entry splash screen
├── widgets/        # Reusable UI components
└── main.dart       # App entry point
```

---

## 🚀 Installation

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (>= 3.1.2)
- [Dart](https://dart.dev/get-dart)
- [Android Studio / VS Code](https://docs.flutter.dev/get-started/editor)

### Frontend Setup
1. **Clone the repository**:
   ```bash
   git clone https://github.com/MahmouddSalama/heart_detection_application.git
   cd heart_detection_application
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```

### Backend Setup (Inferred)
The app expects a Flask server running at `http://192.168.1.6:5000/predict`.
1. Ensure the Python environment is set up.
2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
3. Start the Flask server.

---

## ⚙️ Configuration

### Firebase Setup
This project uses Firebase. You need to configure your own Firebase project:
1. Create a project in [Firebase Console](https://console.firebase.google.com/).
2. Replace `android/app/google-services.json` with your own configuration.
3. Update `lib/firebase_options.dart` if necessary.

### API Endpoint
The current API endpoint is hardcoded in [ai_servise.dart](file:///lib/services/ai_servise.dart#L23). Update it to your server's IP address:
```dart
http.post(Uri.parse('http://YOUR_SERVER_IP:5000/predict'), ...)
```

---

## 📝 Usage
1. Open the app and log in or create an account.
2. On the home screen, fill in the health metrics (Age, Cholesterol, Blood Pressure, etc.).
3. Click **"Predict"**.
4. A result dialog will appear showing the prediction outcome.

---

## 🤝 Contributing
Contributions are welcome! Please follow these steps:
1. Fork the Project.
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`).
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`).
4. Push to the Branch (`git push origin feature/AmazingFeature`).
5. Open a Pull Request.

---

## 👤 Author
**Mahmoud Salama**
- GitHub: [@MahmouddSalama](https://github.com/MahmouddSalama)

---

## 📜 License
Distributed under the MIT License. See `LICENSE` for more information.

---

## 🙏 Acknowledgements
- [Google Fonts](https://fonts.google.com/)
- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
