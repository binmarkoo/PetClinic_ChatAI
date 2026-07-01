<div align="center">

# 🐾 Petclinic App 🏥

### *Tierarzt-Management, aber in cool* 🐶🐱

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Material 3](https://img.shields.io/badge/Material_3-757575?style=for-the-badge&logo=materialdesign&logoColor=white)

*Eine Cross-Platform App für die Tierarztpraxis — für Besitzer UND Admins.* 📱

</div>

---

## 🩺 Worum geht's?

Eine Flutter-App zum Verwalten einer Tierarztpraxis. Zwei Welten in einer App: **Tierbesitzer** kümmern sich um ihre Lieblinge und Termine, **Admins** behalten die ganze Praxis im Griff. 🐕🐈

## ✨ Features

### 🐶 Für Tierbesitzer
- 🔐 Login & Profil
- 🐾 Haustiere verwalten
- 📅 Termine buchen & ansehen (mit Kalender!)
- 💬 Support & Kontakt

### 👨‍⚕️ Für Admins
- 📊 Eigenes Dashboard
- 🐕 Tiere, Besitzer, Tierärzte & User managen
- 📋 Termine & Behandlungsprotokolle

## 🛠️ Tech Stack

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart_≥3.0-0175C2?style=flat&logo=dart&logoColor=white)
![Provider](https://img.shields.io/badge/Provider-State_Mgmt-blue?style=flat)

- 🔄 **Provider** fürs State Management
- 📅 **table_calendar** für die Termine
- 🌍 **intl** für Datum & Lokalisierung
- 🎨 **Material 3** mit custom Theme

## 🚀 Los geht's

```bash
# 1️⃣ Clonen
git clone https://github.com/binmarkoo/PetClinic_ChatAI.git
cd PetClinic_ChatAI

# 2️⃣ Packages holen 📦
flutter pub get

# 3️⃣ Ab die Post 🚀
flutter run
```

Bestimmte Plattform? Kein Problem: 🎯
```bash
flutter run -d chrome    # 🌐 Web
flutter run -d macos     # 🍎 macOS
flutter run -d windows   # 🪟 Windows
```

## 🗂️ Projektstruktur

```
lib/
├── 🚪 main.dart          # Einstieg & Routing
├── 📦 models/            # App State & Modelle
├── 📱 screens/
│   ├── 🐶 user/          # Besitzer-Screens
│   └── 👨‍⚕️ admin/         # Admin-Screens
├── 🎨 theme/             # App Theme
└── 🧩 widgets/           # Shared Widgets & Navigation
