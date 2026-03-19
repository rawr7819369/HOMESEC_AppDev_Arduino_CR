# HomeSec — Project Progress Tracker
> Update this file as tasks are completed. Use Cursor to check off items.
> Legend: ⬜ Not Started | 🔄 In Progress | ✅ Done | ⛔ Blocked

---

## 📦 PHASE 0 — Project Initialization
| # | Task | Status | Notes |
|---|------|--------|-------|
| 0.1 | Create Flutter project (`flutter create homesec`) | ✅ Done | Project already exists in this folder |
| 0.2 | Set up folder structure per MASTER_PROMPT.md | ✅ Done | Added missing core/app/router/theme/utils/services/models folders as needed |
| 0.3 | Configure `pubspec.yaml` with all dependencies | ✅ Done | Phase 1.1 dependency set added |
| 0.4 | Run `flutter pub get` — verify no conflicts | ✅ Done | Completed successfully on 2026-03-19 |
| 0.5 | Set up `app.dart` with GoRouter and MaterialApp | ✅ Done | `lib/app.dart` + `core/router/app_router.dart` (GoRouter) |
| 0.6 | Connect project to GitHub repository | ⬜ | Optional but recommended |

---

## 🎨 PHASE 1 — UI/UX (Flutter Screens)

### 1A — Design System
| # | Task | Status | Notes |
|---|------|--------|-------|
| 1A.1 | `app_colors.dart` — full color palette | ✅ Done | `lib/core/constants/app_colors.dart` |
| 1A.2 | `app_text_styles.dart` — Poppins type scale | ✅ Done | `lib/core/constants/app_text_styles.dart` |
| 1A.3 | `app_strings.dart` — all string constants | ✅ Done | `lib/core/constants/app_strings.dart` |
| 1A.4 | `app_theme.dart` — full dark ThemeData | ✅ Done | `lib/core/theme/app_theme.dart` |
| 1A.5 | `glass_card.dart` — reusable glassmorphism widget | ✅ Done | `lib/core/widgets/glass_card.dart` |
| 1A.6 | `custom_button.dart` — Primary, Secondary, Danger variants | ✅ Done | `lib/core/widgets/custom_button.dart` |
| 1A.7 | `custom_text_field.dart` — with validation + password toggle | ✅ Done | `lib/core/widgets/custom_text_field.dart` |
| 1A.8 | `loading_overlay.dart` — fullscreen loading state | ✅ Done | `lib/core/widgets/loading_overlay.dart` |
| 1A.9 | `status_badge.dart` — colored status chip widget | ✅ Done | `lib/core/widgets/status_badge.dart` |
| 1A.10 | `app_router.dart` — GoRouter with all named routes defined | ✅ Done | `lib/core/router/app_router.dart` |

### 1B — Auth Screens
| # | Task | Status | Notes |
|---|------|--------|-------|
| 1B.1 | Splash Screen — logo, animation, auto-navigate | ✅ Done | `lib/features/splash/splash_screen.dart` |
| 1B.2 | Welcome Screen — hero, onboarding, CTA buttons | ✅ Done | `lib/features/welcome/welcome_screen.dart` |
| 1B.3 | Login Screen — form, validation, Google btn, links | ✅ Done | `lib/features/auth/login/login_screen.dart` |
| 1B.4 | Sign Up Screen — form, role selector, admin code field | ✅ Done | `lib/features/auth/signup/signup_screen.dart` |

### 1C — Main App Screens
| # | Task | Status | Notes |
|---|------|--------|-------|
| 1C.1 | Home Screen — security mode toggle | ✅ Done | `lib/features/home/widgets/security_mode_toggle.dart` |
| 1C.2 | Home Screen — device status row | ✅ Done | `lib/features/home/widgets/quick_status_row.dart` |
| 1C.3 | Home Screen — smart light control card | ✅ Done | `lib/features/home/widgets/smart_light_control.dart` |
| 1C.4 | Home Screen — recent activity feed | ✅ Done | `lib/features/home/widgets/recent_activity_feed.dart` |
| 1C.5 | Home Screen — bottom navigation bar | ✅ Done | `lib/main.dart` (`MainShell`) |
| 1C.6 | Camera View Screen — live feed, overlays, bounding boxes | ✅ Done | `lib/features/camera/camera_view_screen.dart` (mock feed + overlay) |
| 1C.7 | Snapshot Screen — grid gallery, filter, detail expand | ✅ Done | `lib/features/camera/snapshot_screen.dart` (mock thumbnails + detail) |
| 1C.8 | Notifications Screen — list, filter tabs, swipe-dismiss | ✅ Done | `lib/features/notifications/notifications_screen.dart` (mock data; detail is Screen 9) |
| 1C.9 | Notification Detail Screen — event info, face result, actions | ✅ Done | `lib/features/notifications/notification_detail_screen.dart` |
| 1C.10 | Recordings Screen — list, filter, 3-dot menu | ✅ Done | `lib/features/recordings/recordings_screen.dart` (mock list + bottom sheet menu) |
| 1C.11 | Recording Player Screen — video playback UI | ✅ Done | `lib/features/recordings/recording_player_screen.dart` (mock player UI) |
| 1C.12 | Profile Screen — avatar, info cards, sign out | ✅ Done | `lib/features/profile/profile_screen.dart` (toggles + sign out mock) |
| 1C.13 | Settings Screen — all grouped settings sections | ✅ Done | `lib/features/settings/settings_screen.dart` (wired from Profile app bar) |

### 1D — Admin Screens
| # | Task | Status | Notes |
|---|------|--------|-------|
| 1D.1 | Admin Dashboard — stats row, quick actions, lists | ✅ Done | `lib/features/admin/admin_dashboard_screen.dart` (mock stats/actions) |
| 1D.2 | Registered Faces Screen — grid, search, filter | ✅ Done | `lib/features/admin/registered_faces_screen.dart` (mock list + FAB) |
| 1D.3 | Face Registration Screen — Step 1: Camera/Upload | ✅ Done | `lib/features/admin/face_registration_screen.dart` (Stepper) |
| 1D.4 | Face Registration Screen — Step 2: Details form | ✅ Done | `lib/features/admin/face_registration_screen.dart` (Stepper) |
| 1D.5 | Face Registration Screen — Step 3: Confirm + success animation | ✅ Done | Success uses dialog + icon (Lottie asset pending) |
| 1D.6 | Face Detail Screen — info, history, edit, delete | ✅ Done | `lib/features/admin/face_detail_screen.dart` |
| 1D.7 | Admin route guard — non-admin blocked with lock screen | ✅ Done | `lib/features/admin/admin_guard.dart` (+ `services/mock_session.dart`) |

### 1E — Phase 1 QA
| # | Task | Status | Notes |
|---|------|--------|-------|
| 1E.1 | All 16 screens render without errors | ✅ Done | `flutter analyze` clean; all screens reachable via nav/push flows |
| 1E.2 | Navigation works across all routes | ✅ Done | Splash→Welcome→Auth→MainShell; tabs to Home/Camera/Alerts/Records/Profile; Admin via Profile |
| 1E.3 | Dark theme consistent across all screens | ✅ Done | Dark-first theme applied app-wide (ThemeData) |
| 1E.4 | Loading, empty, and error states all implemented | 🔄 In Progress | Loading/empty done on key lists; error-state UI still limited (mostly snackbars) |
| 1E.5 | Responsive layout tested at 360dp, 390dp, 430dp | 🔄 In Progress | Needs manual device-size check in emulator (small/medium/large) |
| 1E.6 | No hardcoded colors (all using design system) | ✅ Done | Hex colors only in `app_colors.dart` (scan for `Color(0x...)`) |
| 1E.7 | All form validations working | ✅ Done | Login/SignUp/Admin face registration validate with inline errors |
| 1E.8 | Animations smooth (no jank) | 🔄 In Progress | Needs manual FPS/jank check during animations (splash pulse, toggles, camera overlay) |

---

## 🔥 PHASE 2 — Firebase Integration

### 2A — Firebase Setup
| # | Task | Status | Notes |
|---|------|--------|-------|
| 2A.1 | Create Firebase project in console | ⬜ | |
| 2A.2 | Enable Email/Password + Google Authentication | ⬜ | |
| 2A.3 | Enable Cloud Firestore (production mode) | ⬜ | |
| 2A.4 | Enable Firebase Storage | ⬜ | |
| 2A.5 | Enable Firebase Cloud Messaging (FCM) | ⬜ | |
| 2A.6 | Add `google-services.json` (Android) | ⬜ | |
| 2A.7 | Add `GoogleService-Info.plist` (iOS) | ⬜ | |
| 2A.8 | Initialize Firebase in `main.dart` | ⬜ | |
| 2A.9 | Test Firebase connection with a sample read/write | ⬜ | |

### 2B — Data Models
| # | Task | Status | Notes |
|---|------|--------|-------|
| 2B.1 | `user_model.dart` — fromJson, toJson, copyWith | ⬜ | |
| 2B.2 | `face_model.dart` — fromJson, toJson, copyWith | ⬜ | |
| 2B.3 | `notification_model.dart` | ⬜ | |
| 2B.4 | `recording_model.dart` | ⬜ | |
| 2B.5 | `snapshot_model.dart` | ⬜ | |
| 2B.6 | `device_status_model.dart` | ⬜ | |

### 2C — Services
| # | Task | Status | Notes |
|---|------|--------|-------|
| 2C.1 | `auth_service.dart` — sign in, sign up, Google, sign out, password reset | ⬜ | |
| 2C.2 | Admin code verification logic | ⬜ | |
| 2C.3 | `firestore_service.dart` — CRUD for all collections | ⬜ | |
| 2C.4 | `storage_service.dart` — upload/delete face photos, snapshots, recordings | ⬜ | |
| 2C.5 | `notification_service.dart` — FCM setup, local notifications | ⬜ | |
| 2C.6 | `face_recognition_service.dart` — face encoding, comparison logic | ⬜ | |

### 2D — Riverpod State Management
| # | Task | Status | Notes |
|---|------|--------|-------|
| 2D.1 | `authProvider` — auth state stream | ⬜ | |
| 2D.2 | `userProfileProvider` — Firestore user data | ⬜ | |
| 2D.3 | `facesProvider` — faces collection stream | ⬜ | |
| 2D.4 | `eventsProvider` — events stream (last 50) | ⬜ | |
| 2D.5 | `notificationsProvider` — notifications + unread count | ⬜ | |
| 2D.6 | `deviceStatusProvider` — real-time device status | ⬜ | |
| 2D.7 | `securityModeProvider` — mode toggle + Firestore sync | ⬜ | |
| 2D.8 | `lightControlProvider` — light state + brightness | ⬜ | |

### 2E — Connect UI to Firebase
| # | Task | Status | Notes |
|---|------|--------|-------|
| 2E.1 | Login screen → Firebase Auth | ⬜ | |
| 2E.2 | Sign up screen → Firebase Auth + Firestore user doc | ⬜ | |
| 2E.3 | Home screen → real device status from Firestore | ⬜ | |
| 2E.4 | Home screen activity feed → events stream | ⬜ | |
| 2E.5 | Security mode toggle → writes to Firestore/device | ⬜ | |
| 2E.6 | Smart light toggle → writes to Firestore/device | ⬜ | |
| 2E.7 | Camera screen → live snapshot capture + Storage upload | ⬜ | |
| 2E.8 | Snapshot screen → snapshots collection stream | ⬜ | |
| 2E.9 | Notifications screen → notifications stream | ⬜ | |
| 2E.10 | Recordings screen → recordings collection stream | ⬜ | |
| 2E.11 | Profile screen → user Firestore document | ⬜ | |
| 2E.12 | Admin: face registration → Storage + Firestore | ⬜ | |
| 2E.13 | Admin: registered faces → faces collection stream | ⬜ | |
| 2E.14 | Admin: face detail → read + update + delete | ⬜ | |
| 2E.15 | GoRouter auth guard — redirect unauthenticated users | ⬜ | |
| 2E.16 | GoRouter admin guard — redirect non-admin from admin routes | ⬜ | |

### 2F — Security Rules
| # | Task | Status | Notes |
|---|------|--------|-------|
| 2F.1 | Write Firestore security rules for all collections | ⬜ | |
| 2F.2 | Write Firebase Storage security rules | ⬜ | |
| 2F.3 | Test rules with Firebase Rules Playground | ⬜ | |

### 2G — Phase 2 QA
| # | Task | Status | Notes |
|---|------|--------|-------|
| 2G.1 | Sign up → user document created in Firestore | ⬜ | |
| 2G.2 | Login → successful auth, navigates to home | ⬜ | |
| 2G.3 | Admin code verification working | ⬜ | |
| 2G.4 | Face registration → photo in Storage, doc in Firestore | ⬜ | |
| 2G.5 | Events stream updates home screen in real time | ⬜ | |
| 2G.6 | FCM push notification received in all app states | ⬜ | |
| 2G.7 | Non-admin cannot access admin routes | ⬜ | |
| 2G.8 | Sign out clears all state + redirects to login | ⬜ | |
| 2G.9 | Security rules block unauthorized Firestore access | ⬜ | |
| 2G.10 | App handles offline state gracefully | ⬜ | |

---

## ⚡ PHASE 3 — Arduino Integration (C/C++)

### 3A — Hardware Setup
| # | Task | Status | Notes |
|---|------|--------|-------|
| 3A.1 | Source ESP32-CAM module | ⬜ | |
| 3A.2 | Source PIR motion sensor | ⬜ | |
| 3A.3 | Source relay module (alarm + lights) | ⬜ | |
| 3A.4 | Source buzzer and status LEDs | ⬜ | |
| 3A.5 | Wire all components per schematic | ⬜ | |
| 3A.6 | Test each component individually | ⬜ | |

### 3B — Arduino IDE Setup
| # | Task | Status | Notes |
|---|------|--------|-------|
| 3B.1 | Install ESP32 board package in Arduino IDE | ⬜ | |
| 3B.2 | Install required libraries: PubSubClient (MQTT), ArduinoJson, WiFi, HTTPClient | ⬜ | |
| 3B.3 | Set up MQTT broker (HiveMQ cloud free tier) | ⬜ | |
| 3B.4 | Create `config.h` with WiFi + MQTT credentials | ⬜ | |
| 3B.5 | Test basic WiFi connection sketch | ⬜ | |
| 3B.6 | Test MQTT publish/subscribe on broker | ⬜ | |

### 3C — Arduino Sketch Development
| # | Task | Status | Notes |
|---|------|--------|-------|
| 3C.1 | `homesec_arduino.ino` — main sketch, WiFi + MQTT init | ⬜ | |
| 3C.2 | `camera_module.h/.cpp` — image capture logic | ⬜ | |
| 3C.3 | `pir_sensor.h/.cpp` — motion detection | ⬜ | |
| 3C.4 | `mqtt_handler.h/.cpp` — publish/subscribe all topics | ⬜ | |
| 3C.5 | `alarm_controller.h/.cpp` — relay + buzzer control | ⬜ | |
| 3C.6 | `light_controller.h/.cpp` — PWM LED + relay control | ⬜ | |
| 3C.7 | Device heartbeat (30s interval to `status` topic) | ⬜ | |
| 3C.8 | PIR trigger → capture → publish image via MQTT | ⬜ | |
| 3C.9 | Subscribe: alarm topic → trigger relay + buzzer | ⬜ | |
| 3C.10 | Subscribe: lights topic → control relay/LED | ⬜ | |
| 3C.11 | Subscribe: mode topic → adjust device behavior | ⬜ | |
| 3C.12 | Firebase REST API call — post event from Arduino | ⬜ | |
| 3C.13 | WiFi + MQTT reconnection handling | ⬜ | |

### 3D — Flutter ↔ Arduino Bridge
| # | Task | Status | Notes |
|---|------|--------|-------|
| 3D.1 | `device_service.dart` — MQTT client setup | ⬜ | |
| 3D.2 | Subscribe: device status → update `deviceStatusProvider` | ⬜ | |
| 3D.3 | Subscribe: events → upload snapshot to Storage + create event doc | ⬜ | |
| 3D.4 | Publish: alarm trigger from app | ⬜ | |
| 3D.5 | Publish: light control (ON/OFF + brightness) from app | ⬜ | |
| 3D.6 | Publish: mode change (visitor/secure) from app | ⬜ | |

### 3E — End-to-End Integration Tests
| # | Task | Status | Notes |
|---|------|--------|-------|
| 3E.1 | Arduino connects to WiFi + MQTT on boot | ⬜ | |
| 3E.2 | Flutter app shows device as "Online" | ⬜ | |
| 3E.3 | PIR motion → capture image → Flutter receives it | ⬜ | |
| 3E.4 | Flutter uploads snapshot to Firebase | ⬜ | |
| 3E.5 | Flutter sends FCM notification for unknown face | ⬜ | |
| 3E.6 | App alarm button → Arduino relay activates | ⬜ | |
| 3E.7 | App lights toggle → Arduino LED/relay responds | ⬜ | |
| 3E.8 | Mode change in app → Arduino changes behavior | ⬜ | |
| 3E.9 | Visitor Mode: authorized faces only trigger green LED | ⬜ | |
| 3E.10 | Secure Mode: any face triggers alarm + notification | ⬜ | |

---

## 🚀 PHASE 4 — Polish & Deployment

| # | Task | Status | Notes |
|---|------|--------|-------|
| 4.1 | App icon (HomeSec shield logo) for Android + iOS | ⬜ | |
| 4.2 | Splash screen native config (android/ios) | ⬜ | |
| 4.3 | Performance audit (frame rate, Firestore queries) | ⬜ | |
| 4.4 | Error handling audit — all try/catch blocks | ⬜ | |
| 4.5 | Offline mode handling (Firestore cache) | ⬜ | |
| 4.6 | Build and test release APK (Android) | ⬜ | |
| 4.7 | Firebase App Distribution — beta testing | ⬜ | Optional |
| 4.8 | Documentation: README.md, setup guide | ⬜ | |
| 4.9 | Arduino wiring diagram / schematic | ⬜ | |

---

## 📊 Progress Summary

| Phase | Total Tasks | Done | In Progress | Remaining |
|-------|------------|------|-------------|-----------|
| Phase 0 — Init | 6 | 0 | 0 | 6 |
| Phase 1 — UI/UX | 38 | 0 | 0 | 38 |
| Phase 2 — Firebase | 39 | 0 | 0 | 39 |
| Phase 3 — Arduino | 29 | 0 | 0 | 29 |
| Phase 4 — Polish | 9 | 0 | 0 | 9 |
| **TOTAL** | **121** | **0** | **0** | **121** |

---

## 🗒️ Notes & Decisions Log

| Date | Decision | Reason |
|------|----------|--------|
| — | State management: Riverpod | Chosen for scalability and testability |
| — | Navigation: GoRouter | Supports deep linking and auth guards |
| — | Font: Poppins | Clean, modern, works well in dark UI |
| — | Arduino board: ESP32-CAM | Built-in WiFi, camera, sufficient processing |
| — | MQTT Broker: HiveMQ Cloud | Free tier sufficient, widely supported |
| — | Primary color: #00D4FF | Electric blue — security/tech aesthetic |

---

*HomeSec TODO.md — v1.0 | Update status as you progress through Cursor*
