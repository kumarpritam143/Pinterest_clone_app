# 📌 Pinterest Clone App (Flutter)

A modern **Pinterest-inspired mobile application** built using **Flutter**, featuring authentication flow, image discovery, search, save pins, and profile management.  
This project focuses on **clean UI**, **smooth navigation**, and **real-world app architecture**.

---

## ✨ Features

- 🔐 **Authentication Flow**
  - Welcome Screen
  - Email Signup
  - Password, Age, Gender & Country setup
  - Topic selection onboarding

- 🏠 **Home Feed**
  - Masonry-style pin layout
  - Images fetched from **Unsplash API**

- 🔍 **Search**
  - Search photos by keywords
  - Category-based exploration
  - Hero image slider

- 📌 **Pin Details**
  - View full image
  - Save / Unsave pins
  - Explore related pins

- 👤 **Profile**
  - View saved pins
  - Tabs: Pins, Boards, Collages
  - Persistent saved data (Riverpod)

- 🧭 **Bottom Navigation**
  - Home
  - Search
  - Create
  - Notifications
  - Profile

- 🌙 **Dark Mode UI**
  - Pinterest-like black theme
  - Smooth animations & transitions

---

## 🛠️ Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **State Management:** Riverpod
- **Routing:** GoRouter
- **API:** Unsplash API
- **Architecture:** Feature-based clean structure

---

## 📁 Project Structure

lib/
│── features/
│ ├── auth/
│ ├── home/
│ ├── search/
│ ├── profile/
│ ├── pin_detail/
│ └── notifications/
│
│── services/
│── providers/
│── widgets/
│── router/
│── app_shell.dart
│── main.dart

🚀 Getting Started

1️⃣ Clone the repository
git clone https://github.com/kumarpritam143/Pinterest_clone_app.git

2️⃣ Navigate to project
cd Pinterest_clone_app

3️⃣ Install dependencies
flutter pub get

4️⃣ Run the app
flutter run

🔑 Unsplash API Setup
Create an account on Unsplash Developers

Generate an Access Key

Add it to your API service file:

Authorization: Client-ID YOUR_ACCESS_KEY

⚠️ Do not expose your API key in public repositories.

📦 Build APK (Debug)
flutter build apk --debug
APK location:

build/app/outputs/flutter-apk/app-debug.apk

📦 Build APK (Release)
flutter build apk --release

🧪 Testing
flutter test


