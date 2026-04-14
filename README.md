# 🍽️ Recipedia

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-blue?logo=dart&logoColor=white)
![Status](https://img.shields.io/badge/status-submission-yellow)

> **Recipedia** adalah aplikasi resep masakan berbasis Flutter dengan antarmuka modern dan animasi yang menarik. Temukan inspirasi masakan favoritmu dengan pengalaman pengguna yang smooth dan elegan.


---

## 📚 Daftar Isi

- [✨ Fitur](#-fitur)
- [🛠 Teknologi](#-teknologi)
- [📋 Prasyarat](#-prasyarat)
- [🚀 Cara Menjalankan](#-cara-menjalankan)
- [📦 Build untuk Production](#-build-untuk-production)
- [📁 Struktur Proyek](#-struktur-proyek)
- [❓ Troubleshooting](#-troubleshooting)
- [🤝 Kontribusi](#-kontribusi)
- [📄 Lisensi](#-lisensi)
- [🙏 Credits](#-credits)

---

## ✨ Fitur

- 🎬 **Animated Splash Screen**
  - Fade & scale animation dengan efek elastic
  - Gradient background yang menarik
  - Auto-navigate ke halaman utama

- 🎨 **Modern UI Design**
  - Material Design 3 compliant
  - Custom theme dengan warna konsisten
  - Responsive layout untuk berbagai ukuran layar

- 🚀 **Smooth Navigation**
  - PageRouteBuilder dengan fade transition
  - Navigasi yang intuitif dan cepat

- 🧩 **Clean Architecture Ready**
  - Struktur kode yang terorganisir
  - Mudah dikembangkan dengan fitur baru

---

## 🛠 Teknologi

| Kategori | Teknologi |
|----------|-----------|
| **Framework** | Flutter 3.x |
| **Language** | Dart 3.x |
| **State Management** | StatefulWidget (extendable ke Provider/Bloc) |
| **Navigation** | MaterialPageRoute, PageRouteBuilder |
| **Animation** | AnimationController, Tween, CurvedAnimation |
| **UI** | Material Design, LinearGradient, Transitions |

---

## 📋 Prasyarat

Pastikan Anda telah menginstal:

- ✅ **Flutter SDK** ≥ 3.0.0 — [Panduan Instalasi](https://flutter.dev/docs/get-started/install)
- ✅ **Dart SDK** ≥ 3.0.0 (termasuk dalam Flutter)
- ✅ **Android Studio** / **VS Code** dengan ekstensi Flutter
- ✅ **Git** — [git-scm.com](https://git-scm.com/)
- ✅ **Emulator** / **Device Fisik** (Android/iOS)

🔍 **Verifikasi instalasi:**
```bash 
flutter doctor
flutter --version 
```
## 🚀 Cara Menjalankan
1. Clone Repository

```bash
git clone https://github.com/username/recipedia-flutter.git
cd recipedia-flutter
```

2. Install Dependencies
``` bash
flutter pub get
```
Perintah ini mengunduh semua package yang terdaftar di pubspec.yaml.
3. Siapkan Device / Emulator
Android:
``` bash
# Buka emulator via Android Studio, atau
flutter emulators --launch <emulator_id>

# Atau hubungkan HP fisik dengan USB Debugging aktif
flutter devices
```
iOS (macOS only):
``` bash
# Buka Simulator
open -a Simulator

# Atau jalankan langsung ke device
flutter run
```

Web (opsional):
```bash
flutter config --enable-web
flutter run -d chrome
```