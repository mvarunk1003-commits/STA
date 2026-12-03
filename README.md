# Shaankara Tattva Prasara Abhiyana (SSTPA)

> *Sringeri Sri Sharada Peetham Initiative* — Organization Management Web Portal, REST/WebSocket API, and Cross-Platform Flutter Mobile Application.

---

## Architecture

```text
f:\sta
├── backend/              Express + SQLite REST API, WebSocket server & static host
│   ├── database/         SQLite database, schema.sql & migration utilities
│   ├── releases/         Built Android APK distribution (served at /download/apk)
│   ├── routes/           Modular API route handlers (auth, events, members, BFF, etc.)
│   ├── uploads/          Uploaded event photos & media assets
│   ├── utils/            Realtime WebSocket broadcaster
│   └── server.js         Application entry point
├── frontend/             Responsive PWA Web Portal (English, Kannada & Sanskrit)
│   ├── css/              Sacred saffron-and-ivory design system (app.css)
│   ├── data/             Regional hierarchy JSON (south_india_locations.json)
│   ├── images/           Emblem, guru header & visual assets
│   └── js/               App shell, i18n engine & cascading location selectors
├── mobile_app/           Flutter Android/iOS/Web client synchronized with backend API
├── scripts/              Automation scripts (APK release build & orphan upload cleanup)
├── start-server.bat      One-click Windows launcher for backend + web portal
├── build-apk.bat         One-click Windows launcher for Flutter release APK build
├── clean-all.bat         One-click workspace & cache maintenance utility
└── package.json          Root workspace script orchestrator
```

---

## Quick Start

### Prerequisites
- **Node.js** (v18+ recommended)
- **Flutter SDK** (for building the mobile APK)

### 1. Start the Server & Web Portal
Run from the repository root:
```bat
start-server.bat
```
Or via npm:
```bash
npm install --prefix backend
npm start
```
The server starts on `http://localhost:5000` (or `PORT` in `backend/.env`) with WebSocket support at `ws://localhost:5000/ws`.

### 2. Run Automated Tests
```bash
npm test
```

### 3. Build Mobile Release APK
```bat
build-apk.bat
```
Or via npm:
```bash
npm run build:mobile
```
The compiled APK is copied to `backend/releases/app-release.apk` and served at `/download/apk`.

### 4. Clean Orphaned Uploads & Build Caches
```bat
clean-all.bat
```
Or via npm:
```bash
npm run clean
```

---

## Key Features
- **Public Portal**: Upcoming satsangs & shibiras, photo gallery, guest photo submissions, and cascading State/District/Taluk coordinator lookup.
- **Role-Based Coordinator Dashboard**: Tiered access for Administrators, State, District, and Taluk Coordinators.
- **Multilingual Support**: Seamless switching across English, Kannada (`ಕನ್ನಡ`), and Sanskrit (`संस्कृतम्`).
- **Offline-Ready PWA & Native Mobile App**: Service worker caching on web plus a native Flutter app sharing the same visual language and API.
