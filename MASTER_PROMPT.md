# 🏠 HomeSec — Master Cursor AI Prompt
> Copy and paste this entire prompt into Cursor's AI chat (Composer/Agent mode) to initialize your project.
> Phase coverage: Flutter UI/UX → Firebase → Arduino (C/C++)

---

## 🧠 SYSTEM CONTEXT — READ THIS FIRST

You are an expert **Flutter developer**, **UI/UX designer**, **Firebase architect**, and **IoT engineer**. You will help me build **HomeSec** — a smart home security mobile application built with Flutter, integrated with Firebase for cloud services, and an Arduino-based IoT hardware device.

We will work **step by step**, phase by phase. **Do not jump ahead.** Each phase must be completed and confirmed before proceeding to the next. Always ask for confirmation before starting a new phase or making assumptions.

**Working environment:** Cursor IDE  
**State management:** Riverpod (or Provider — confirm with me before choosing)  
**Navigation:** GoRouter  
**Design language:** Dark-first, security/tech aesthetic — deep navy/dark slate background, electric blue (#00D4FF) and white accents, subtle green for "safe" states, red for alerts/alarms. Use glassmorphism cards, subtle gradient overlays, and clean sans-serif typography (e.g., `Inter` or `Poppins`).  
**Target platform:** Android (primary), iOS (secondary)

---

## 📦 PROJECT OVERVIEW

**App Name:** HomeSec  
**Tagline:** Smart Security. Always Watching.  
**Purpose:** A mobile security app that pairs with an Arduino IoT device to provide real-time face recognition, smart lighting control, intrusion alerts, and admin-managed access control.

### Core Capabilities:
- Face recognition for authorized/unauthorized users
- Real-time push notifications on unknown face detection
- Smart light control (ON/OFF/intensity)
- Security modes: **Visitor Mode** and **Secure Mode**
- Admin dashboard for face registration and access management
- Cloud-based face data + recording storage via Firebase
- Camera live view and snapshot capture
- Notification history and recording logs

---

## 🗂️ FOLDER STRUCTURE

Generate and maintain this Flutter project folder structure:

```
homesec/
├── lib/
│   ├── main.dart
│   ├── app.dart                        # App root, GoRouter setup, theme
│   ├── core/
│   │   ├── constants/
│   │   │   ├── app_colors.dart
│   │   │   ├── app_text_styles.dart
│   │   │   └── app_strings.dart
│   │   ├── theme/
│   │   │   └── app_theme.dart
│   │   ├── router/
│   │   │   └── app_router.dart
│   │   ├── utils/
│   │   │   ├── validators.dart
│   │   │   └── date_formatter.dart
│   │   └── widgets/
│   │       ├── custom_button.dart
│   │       ├── custom_text_field.dart
│   │       ├── loading_overlay.dart
│   │       ├── glass_card.dart
│   │       └── status_badge.dart
│   ├── features/
│   │   ├── splash/
│   │   │   └── splash_screen.dart
│   │   ├── welcome/
│   │   │   └── welcome_screen.dart
│   │   ├── auth/
│   │   │   ├── login/
│   │   │   │   ├── login_screen.dart
│   │   │   │   └── login_controller.dart
│   │   │   └── signup/
│   │   │       ├── signup_screen.dart
│   │   │       └── signup_controller.dart
│   │   ├── home/
│   │   │   ├── home_screen.dart
│   │   │   ├── home_controller.dart
│   │   │   ├── widgets/
│   │   │   │   ├── security_mode_toggle.dart
│   │   │   │   ├── quick_stats_card.dart
│   │   │   │   ├── recent_activity_feed.dart
│   │   │   │   └── smart_light_control.dart
│   │   ├── camera/
│   │   │   ├── camera_view_screen.dart
│   │   │   ├── snapshot_screen.dart
│   │   │   └── camera_controller.dart
│   │   ├── notifications/
│   │   │   ├── notifications_screen.dart
│   │   │   └── notification_detail_screen.dart
│   │   ├── recordings/
│   │   │   ├── recordings_screen.dart
│   │   │   └── recording_player_screen.dart
│   │   ├── profile/
│   │   │   ├── profile_screen.dart
│   │   │   └── profile_controller.dart
│   │   ├── settings/
│   │   │   └── settings_screen.dart
│   │   └── admin/
│   │       ├── admin_dashboard_screen.dart
│   │       ├── registered_faces_screen.dart
│   │       ├── face_registration_screen.dart
│   │       ├── face_detail_screen.dart
│   │       └── admin_controller.dart
│   ├── models/
│   │   ├── user_model.dart
│   │   ├── face_model.dart
│   │   ├── notification_model.dart
│   │   ├── recording_model.dart
│   │   ├── snapshot_model.dart
│   │   └── device_status_model.dart
│   └── services/
│       ├── firebase/
│       │   ├── auth_service.dart
│       │   ├── firestore_service.dart
│       │   └── storage_service.dart
│       ├── notification_service.dart
│       ├── device_service.dart           # Arduino MQTT/HTTP bridge
│       └── face_recognition_service.dart
├── assets/
│   ├── images/
│   ├── icons/
│   └── animations/                      # Lottie files
├── pubspec.yaml
├── .env                                 # Firebase config keys
└── firebase.json
```

---

## 🎨 PHASE 1 — UI/UX (Flutter Screens)

> **GOAL:** Build all screens with full UI. Use hardcoded/mock data. No backend yet.  
> **Style Rule:** Dark theme, electric blue primary (#00D4FF), glassmorphism panels, smooth transitions, `Poppins` font family.

### 1.1 — `pubspec.yaml` Setup
Add these dependencies first:
```yaml
dependencies:
  flutter:
    sdk: flutter
  go_router: ^14.0.0
  flutter_riverpod: ^2.5.0
  firebase_core: ^3.0.0
  firebase_auth: ^5.0.0
  cloud_firestore: ^5.0.0
  firebase_storage: ^12.0.0
  firebase_messaging: ^15.0.0
  flutter_local_notifications: ^17.0.0
  cached_network_image: ^3.3.0
  image_picker: ^1.0.7
  camera: ^0.11.0
  lottie: ^3.1.0
  fl_chart: ^0.68.0
  intl: ^0.19.0
  shimmer: ^3.0.0
  flutter_animate: ^4.5.0
  dio: ^5.4.0
  mqtt_client: ^10.0.0        # For Arduino communication (Phase 3)
  shared_preferences: ^2.2.0
  permission_handler: ^11.3.0
  google_fonts: ^6.2.0
  flutter_svg: ^2.0.10
  dotenv: ^4.2.0
```

---

### 1.2 — Design System (`core/`)

**Create `app_colors.dart`:**
```dart
// Primary palette — HomeSec dark security theme
const Color kBackground     = Color(0xFF0A0E1A);   // Deep navy
const Color kSurface        = Color(0xFF111827);   // Card surface
const Color kSurfaceLight   = Color(0xFF1C2333);   // Elevated surface
const Color kPrimary        = Color(0xFF00D4FF);   // Electric blue
const Color kSecondary      = Color(0xFF0066FF);   // Deep blue accent
const Color kSuccess        = Color(0xFF00E676);   // Safe/authorized green
const Color kWarning        = Color(0xFFFFB300);   // Warning amber
const Color kDanger         = Color(0xFFFF3D57);   // Alert/alarm red
const Color kTextPrimary    = Color(0xFFFFFFFF);
const Color kTextSecondary  = Color(0xFF8B9BB4);
const Color kBorder         = Color(0xFF1E2D40);
const Color kGlass          = Color(0x1AFFFFFF);   // Glassmorphism fill
```

**Create `glass_card.dart`** — a reusable glassmorphism container widget:
- `BackdropFilter` with `ImageFilter.blur(sigmaX: 10, sigmaY: 10)`
- Border: `1px solid rgba(255,255,255,0.1)`
- Background: `rgba(255,255,255,0.05)`
- Border radius: `16px`

**Create `custom_button.dart`** — with variants:
- `PrimaryButton` — gradient fill (kPrimary → kSecondary), glow shadow
- `SecondaryButton` — outlined with kPrimary border
- `DangerButton` — kDanger fill
- Add loading state with spinner

**Create `custom_text_field.dart`:**
- Dark filled background (`kSurfaceLight`)
- kPrimary focus border glow
- Password toggle visibility
- Prefix icon support

---

### 1.3 — Screens (Build in this exact order)

#### SCREEN 1: Splash Screen (`splash_screen.dart`)
- Full dark background (`kBackground`)
- Centered animated HomeSec logo (shield icon with a lock or eye motif)
- Electric blue pulse ring animation around the logo (use `flutter_animate`)
- App name "HomeSec" in bold white below logo
- Tagline: "Smart Security. Always Watching." in `kTextSecondary`
- Auto-navigate to Welcome after 2.5 seconds
- Add a subtle radial gradient glow behind the logo

#### SCREEN 2: Welcome Screen (`welcome_screen.dart`)
- Full-page onboarding/hero screen
- Background: dark with subtle diagonal grid texture or animated particle effect
- Large hero section: shield illustration or Lottie animation (security theme)
- Headline: "Secure Your Home. Anywhere." (large, bold, white)
- Subtext explaining the app in 1-2 lines
- Two CTA buttons: `[Get Started]` (Primary) and `[Sign In]` (Secondary/outlined)
- Small "Already have an account?" text link at bottom

#### SCREEN 3: Login Screen (`login/login_screen.dart`)
- Dark card centered on screen (glassmorphism card)
- HomeSec logo at top (small)
- Title: "Welcome Back"
- Email and Password fields (custom text fields)
- `[Sign In]` primary button
- "Forgot password?" link
- Divider with "or continue with"
- Google Sign-In button (outlined, with Google icon)
- "Don't have an account? Sign Up" text link
- Show/hide password toggle
- Input validation with inline error messages
- Loading state on button press

#### SCREEN 4: Sign Up Screen (`signup/signup_screen.dart`)
- Similar card layout to Login
- Title: "Create Account"
- Fields: Full Name, Email, Password, Confirm Password
- Role selector: `User` | `Admin` (segmented control or tab style)
- Admin Access Code field — shown only when `Admin` is selected (with info tooltip)
- `[Create Account]` primary button
- "Already have an account? Sign In" link
- Terms & Privacy checkbox

#### SCREEN 5: Home Screen (`home/home_screen.dart`)
This is the main dashboard. It contains:

**Top Bar:**
- Left: HomeSec logo + "HomeSec" text
- Right: notification bell icon (with badge count), profile avatar (circular)

**Security Mode Toggle Card** (prominent, top of screen):
- A large glassmorphism card with two modes:
  - 🟢 **VISITOR MODE** — Green accent, unlocked icon, "Allow known visitors"
  - 🔴 **SECURE MODE** — Red/amber accent, locked icon, "High security active"
- Animated toggle/pill switcher between modes
- Current mode label and status description below

**Device Status Row:**
- Row of small status chips: Camera (●Live/●Offline), Alarm (●Armed/●Off), Lights (●On/●Off), Sensor (●Active/●Offline)
- Each chip is a tappable glassmorphism pill with icon + label + color dot

**Smart Light Control Card:**
- Title: "Smart Lights"
- Icon of a lightbulb
- ON/OFF toggle switch (styled with kPrimary glow when ON)
- Brightness slider (kPrimary colored)
- Room/zone selector chips (e.g., Entrance, Living Room, Garage)

**Recent Activity Feed:**
- Title: "Recent Activity" + "View All" text button
- List of last 5 activity items:
  - Each item: face thumbnail (circular), name or "Unknown Person", timestamp, status badge (Authorized / Unknown / Alert)
  - Unknown faces should show a red `⚠ ALERT` badge
- Subtle shimmer loading state while data loads

**Bottom Navigation Bar:**
- 5 tabs: Home (house icon), Camera (camera icon), Notifications (bell icon), Recordings (video icon), Profile (person icon)
- Active tab: kPrimary color with underline or filled pill
- Smooth tab transition animations

#### SCREEN 6: Camera View Screen (`camera/camera_view_screen.dart`)
- Full screen live feed placeholder (dark rectangle with "LIVE" red badge top-left)
- Overlay controls at bottom:
  - Snapshot button (camera shutter — large, center)
  - Record button (red circle with border)
  - Flip camera icon
- Top overlay: back arrow, "Camera Feed" title, signal/quality indicator
- Face detection overlay: draw animated bounding box rectangles over detected faces (mock UI, use Stack + CustomPaint or AnimatedContainer)
- Face ID label appears below bounding box (e.g., "John Doe ✓" in green, "Unknown ⚠" in red)
- Bottom sheet or side panel: last snapshot thumbnail

#### SCREEN 7: Snapshot Screen (`camera/snapshot_screen.dart`)
- Grid gallery of captured snapshots (2-column masonry or uniform grid)
- Each snapshot card: image thumbnail, timestamp, face detection badge (Authorized/Unknown)
- Filter bar: All | Authorized | Unknown | Alerts
- Tap to expand: full-screen snapshot view with:
  - Image fill
  - Face label overlay
  - Date/time
  - Share and Delete action buttons
- Empty state illustration when no snapshots

#### SCREEN 8: Notifications Screen (`notifications/notifications_screen.dart`)
- Page title: "Notifications"
- Filter tabs: All | Alerts | Access | System
- List of notification cards, each containing:
  - Icon (alert triangle for unknown, checkmark for authorized, gear for system)
  - Title: e.g., "Unknown Person Detected"
  - Subtitle: timestamp and brief description
  - Color-coded left border (red for alerts, green for access, grey for system)
  - Unread indicator dot
- Swipe-to-dismiss functionality
- Empty state: illustration + "No notifications yet"
- Mark all as read button (top right)

#### SCREEN 9: Notification Detail Screen (`notifications/notification_detail_screen.dart`)
- Hero image (snapshot of the event, full width)
- Event title (large)
- Timestamp, mode active at time, location label
- Face recognition result card:
  - Face thumbnail (circular)
  - Name: "Unknown" or registered name
  - Confidence score (percentage with progress bar)
  - Status badge
- Action buttons: `[View Snapshot]` `[Trigger Alarm]` `[Dismiss]`

#### SCREEN 10: Recordings Screen (`recordings/recordings_screen.dart`)
- Page title: "Recordings"
- Filter bar: Today | This Week | This Month + search bar
- List of recording cards:
  - Video thumbnail (with play button overlay)
  - Recording title (auto-generated: "Recording — May 12, 2025 10:42 PM")
  - Duration, file size, mode badge
  - Three-dot menu: Play, Download, Delete
- Tap to play: navigate to Recording Player screen
- Empty state with camera illustration

#### SCREEN 11: Profile Screen (`profile/profile_screen.dart`)
- Header: large circular avatar (editable), user's name, email, role badge (Admin/User)
- Edit Profile button
- Info cards:
  - Account Info section: name, email, phone, role
  - Security section: Change Password, Two-Factor Auth toggle, Biometric login toggle
  - Activity section: Total alerts received, faces registered (if admin), last login
- Sign Out button (danger style, bottom)

#### SCREEN 12: Settings Screen (`settings/settings_screen.dart`)
- Grouped list of settings:
  - **Notifications:** Push notifications toggle, Alert sound toggle, Alert vibration toggle, Quiet hours (time range picker)
  - **Security:** Default mode selector (Visitor/Secure), Auto-arm schedule toggle, Sensitivity level slider (Low/Medium/High)
  - **Device:** Device name, Firmware version, Reconnect device button, Last sync timestamp
  - **App:** Dark/Light mode toggle, Language selector, Clear cache button
  - **About:** App version, Privacy Policy, Terms of Service, Contact Support
- Each section is a labeled group with kSurface card background

#### SCREEN 13: Admin Dashboard Screen (`admin/admin_dashboard_screen.dart`)
> Access restricted to admin role users only. Show lock screen if non-admin tries to access.

- Header: "Admin Panel" + admin badge chip
- Stats row: Total Registered Faces | Alerts Today | Unknown Detections | Active Devices
- Quick actions grid (2x2):
  - 📷 Register New Face
  - 👥 View Registered Faces
  - 📊 View Analytics (chart of events)
  - ⚙️ Device Management
- Recent registrations list (last 5 registered faces with thumbnail + name)
- Recent alerts list (last 5 unknown detections)

#### SCREEN 14: Registered Faces Screen (`admin/registered_faces_screen.dart`)
- Search bar + filter (All / Active / Disabled)
- Grid of registered face cards (2 columns):
  - Face photo (circular, 80px)
  - Name (bold)
  - Role/relation (e.g., Family, Staff, Visitor)
  - Status chip: Active (green) / Disabled (grey)
  - Tap to go to Face Detail
- Floating action button: `+` Register New Face
- Empty state with illustration

#### SCREEN 15: Face Registration Screen (`admin/face_registration_screen.dart`)
- Step indicator (3 steps: Photo → Details → Confirm)
- **Step 1 — Capture Photo:**
  - Camera preview (live, square crop)
  - Capture button
  - OR upload from gallery
  - Face alignment guide overlay (oval outline on camera preview)
  - "Align face within the frame" instruction
- **Step 2 — Enter Details:**
  - Full Name field
  - Relation/Role dropdown: Family | Staff | Visitor | Contractor
  - Phone number field (optional)
  - Notes field (optional)
  - Access level: Full Access | Daytime Only | Custom
- **Step 3 — Confirm & Register:**
  - Summary card: photo, name, role, access level
  - `[Register Face]` primary button
  - `[Back to Edit]` secondary button
  - Loading state + success animation (Lottie checkmark)

#### SCREEN 16: Face Detail Screen (`admin/face_detail_screen.dart`)
- Full-width face photo header (with gradient overlay at bottom)
- Name (large), role badge, status badge
- Info grid: Registered date, Access level, Last recognized, Total recognitions
- Recognition History list: date/time of each recognition event + camera used
- Action buttons: `[Edit Details]` `[Disable Access]` `[Delete Face]`
- Danger zone section (red border card): permanently remove face data with confirmation dialog

---

## 🔥 PHASE 2 — Firebase Integration

> **GOAL:** Connect all screens to Firebase. Replace all mock data with real data.  
> Complete Phase 1 UI first. Get my confirmation before starting Phase 2.

### 2.1 — Firebase Project Setup
Provide step-by-step instructions to:
1. Create a Firebase project in the console
2. Enable: Authentication (Email/Password + Google), Firestore, Storage, Cloud Messaging (FCM)
3. Add `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
4. Initialize Firebase in `main.dart`

### 2.2 — Firestore Database Schema

Design and implement this Firestore schema:

```
/users/{userId}
  - uid: string
  - name: string
  - email: string
  - role: "admin" | "user"
  - photoUrl: string
  - createdAt: timestamp
  - lastLogin: timestamp
  - adminCode: string (only for role=admin, hashed)

/faces/{faceId}
  - id: string
  - name: string
  - relation: "family" | "staff" | "visitor" | "contractor"
  - photoUrl: string         # Firebase Storage URL
  - faceDescriptor: array    # Face encoding vector (128-d)
  - accessLevel: "full" | "daytime" | "custom"
  - phone: string (optional)
  - notes: string (optional)
  - isActive: boolean
  - registeredBy: userId
  - registeredAt: timestamp
  - lastRecognizedAt: timestamp
  - totalRecognitions: number

/events/{eventId}
  - id: string
  - type: "authorized" | "unknown" | "alarm" | "system"
  - personName: string | null
  - faceId: string | null
  - confidence: number (0-1)
  - snapshotUrl: string
  - timestamp: timestamp
  - cameraId: string
  - securityMode: "visitor" | "secure"
  - alarmTriggered: boolean
  - resolved: boolean

/notifications/{notificationId}
  - id: string
  - userId: string
  - title: string
  - body: string
  - type: "alert" | "access" | "system"
  - eventId: string | null
  - isRead: boolean
  - createdAt: timestamp

/recordings/{recordingId}
  - id: string
  - title: string
  - videoUrl: string
  - thumbnailUrl: string
  - duration: number (seconds)
  - fileSize: number (bytes)
  - securityMode: "visitor" | "secure"
  - createdAt: timestamp
  - triggerType: "manual" | "motion" | "face_detection"

/snapshots/{snapshotId}
  - id: string
  - imageUrl: string
  - faceDetected: boolean
  - personName: string | null
  - isAuthorized: boolean | null
  - eventId: string | null
  - capturedAt: timestamp

/devices/{deviceId}
  - id: string
  - name: string
  - type: "arduino_homesec"
  - isOnline: boolean
  - ipAddress: string (local)
  - firmwareVersion: string
  - lastSeen: timestamp
  - securityMode: "visitor" | "secure"
  - lightState: boolean
  - lightBrightness: number (0-100)
  - alarmState: boolean
  - lastEventId: string
```

### 2.3 — Security Rules (Firestore)
Write and apply Firestore security rules:
- Users can only read/write their own `/users/{userId}` document
- `/faces` — read: authenticated users | write: admin role only
- `/events`, `/recordings`, `/snapshots` — read: authenticated users | write: backend/admin only
- `/notifications/{notificationId}` — read/write own notifications only
- `/devices` — read: authenticated users | write: admin only

### 2.4 — Firebase Storage Structure
```
/faces/{userId}/{faceId}.jpg       # Registered face images
/snapshots/{date}/{snapshotId}.jpg # Event snapshots
/recordings/{date}/{recordingId}.mp4
/profile/{userId}/avatar.jpg
```

### 2.5 — Authentication Flow
Implement `auth_service.dart`:
- Email/password sign in and sign up
- Google Sign-In
- Password reset
- On sign-up, create Firestore user document with role
- Admin code verification on admin sign-up (compare against `.env` or Firestore config document)
- Auth state persistence (auto-login)
- GoRouter guard — redirect unauthenticated users to Login, non-admin users away from Admin routes

### 2.6 — FCM Push Notifications
Implement `notification_service.dart`:
- Request notification permissions on first launch
- Register FCM token to user's Firestore document
- Handle foreground, background, and terminated state notifications
- Local notification display (flutter_local_notifications)
- On tap: navigate to notification detail or relevant screen
- Notification types:
  - "Unknown person detected" → navigate to event detail
  - "Alarm triggered" → navigate to home
  - "System alert" → navigate to notifications

### 2.7 — Riverpod Providers
Create providers for:
- `authProvider` — current user auth state stream
- `userProfileProvider` — current user Firestore data
- `facesProvider` — stream of all registered faces
- `eventsProvider` — stream of recent events (last 50)
- `notificationsProvider` — unread notification count + list
- `deviceStatusProvider` — real-time device status stream
- `securityModeProvider` — current mode (visitor/secure) with toggle action
- `lightControlProvider` — smart light state + brightness

---

## ⚡ PHASE 3 — Arduino Integration (C/C++)

> **IMPORTANT:** Do NOT start this phase until Phase 1 and Phase 2 are fully complete and confirmed working.  
> Arduino language: C/C++ (Arduino Programming Language, Arduino IDE)  
> Hardware: Arduino (ESP32 or ESP8266 recommended for WiFi capability)

### 3.1 — Arduino Hardware Components
Document and wire up:
- ESP32 development board (WiFi + Bluetooth built-in)
- Camera module: OV2640 (or ESP32-CAM module)
- PIR motion sensor
- Relay module (for alarm/siren)
- Smart LED strip or relay-controlled lights
- Buzzer (for local alarm)
- Status LEDs (Red = alert, Green = authorized, Blue = idle)

### 3.2 — Arduino to Flutter Communication Protocol
Use **MQTT** (via a broker — recommend HiveMQ cloud free tier) OR **Firebase Realtime Database** directly from ESP32:

**MQTT Topics:**
```
homesec/device/{deviceId}/status         → publish device heartbeat
homesec/device/{deviceId}/event          → publish face detection events
homesec/device/{deviceId}/snapshot       → publish base64 image
homesec/device/{deviceId}/alarm          → subscribe (app triggers alarm)
homesec/device/{deviceId}/lights         → subscribe (app controls lights)
homesec/device/{deviceId}/mode           → subscribe (visitor/secure mode)
```

### 3.3 — Arduino Sketch Structure
```
homesec_arduino/
├── homesec_arduino.ino          # Main sketch
├── config.h                     # WiFi credentials, MQTT broker, Firebase config
├── camera_module.h/.cpp         # ESP32-CAM capture logic
├── face_detection.h/.cpp        # Face detection pre-processing
├── mqtt_handler.h/.cpp          # MQTT publish/subscribe logic
├── firebase_handler.h/.cpp      # Direct Firebase REST API calls
├── alarm_controller.h/.cpp      # Relay/buzzer alarm control
├── light_controller.h/.cpp      # LED/relay light control
└── pir_sensor.h/.cpp            # PIR motion detection
```

### 3.4 — Arduino Sketch Requirements
Write the full Arduino sketch that:
1. Connects to WiFi on boot
2. Connects to MQTT broker
3. Sends heartbeat every 30 seconds to `homesec/device/{id}/status`
4. Reads PIR sensor — on motion: activate camera capture
5. Captures image → sends base64 to Flutter app via MQTT
6. Listens on alarm topic → triggers relay + buzzer
7. Listens on lights topic → controls relay/LED brightness (PWM)
8. Listens on mode topic → adjusts behavior (visitor vs secure)
9. Publishes event metadata to Firebase Firestore via REST API
10. Handles reconnection on WiFi/MQTT disconnect

### 3.5 — Flutter ↔ Arduino Bridge (`device_service.dart`)
Implement the Flutter side MQTT client:
- Connect to same MQTT broker
- Subscribe to device status, events, snapshots
- Publish commands: alarm trigger, light control, mode change
- Parse incoming snapshots → upload to Firebase Storage → create snapshot/event documents
- Update `deviceStatusProvider` on status messages

---

## 🧪 TESTING CHECKLIST

After each phase, verify:

### Phase 1 — UI/UX
- [ ] All 16 screens render without errors
- [ ] Navigation between all screens works correctly
- [ ] Dark theme applied consistently
- [ ] Glassmorphism cards render correctly
- [ ] Animations are smooth (60fps)
- [ ] Admin-only screens are accessible only via admin role mock
- [ ] All form validations show correct inline errors
- [ ] Empty states display on all list screens
- [ ] Loading states / shimmer effects work

### Phase 2 — Firebase
- [ ] Sign up creates user + Firestore document
- [ ] Login authenticates and navigates to home
- [ ] Admin code verification works
- [ ] Face registration uploads to Storage + creates Firestore doc
- [ ] Events stream updates home screen in real time
- [ ] FCM notifications received in all app states
- [ ] Security rules block unauthorized access
- [ ] Sign out clears session + redirects to login

### Phase 3 — Arduino
- [ ] Arduino connects to WiFi and MQTT broker on boot
- [ ] Flutter app shows device as "Online"
- [ ] PIR trigger captures image and sends to Flutter
- [ ] Flutter receives snapshot and uploads to Firebase
- [ ] Alarm trigger from app activates relay on Arduino
- [ ] Light ON/OFF and brightness from app controls Arduino relay
- [ ] Mode change from app reflected in Arduino behavior

---

## 📋 RULES FOR CURSOR AI

When working on this project, always:

1. **Follow the folder structure exactly** — never create files outside the defined structure without asking
2. **Never skip steps** — complete each screen/component fully before moving to the next
3. **Always use the design system** — import colors and styles from `core/constants/`, never hardcode hex values in widgets
4. **Comment your code** — add clear comments on all business logic, state management, and API calls
5. **Handle all states** — every screen must handle: loading, success, empty, and error states
6. **No placeholder functions** — every button and interactive element must have a handler (even if it's a `TODO:` comment for later phases)
7. **Responsive design** — test and handle small (360dp), medium (390dp), and large (430dp) screen widths
8. **Separate concerns** — business logic stays in controllers/providers, UI stays in screen files
9. **Type safety** — always define strong types, no `dynamic` unless unavoidable
10. **Git-friendly** — write code in small, logical commits. Provide commit message suggestions after each milestone.

---

## 🚀 HOW TO START

**Say this to Cursor to begin:**

> "Start Phase 1. Begin with Step 1.1 — generate the `pubspec.yaml` with all required dependencies for HomeSec. Then proceed to Step 1.2 — create the design system files: `app_colors.dart`, `app_text_styles.dart`, `glass_card.dart`, and `custom_button.dart`. Show me each file completely before moving on."

After each screen is complete, say:
> "Screen [N] looks good. Proceed to Screen [N+1]."

When all Phase 1 screens are done, say:
> "Phase 1 complete. Begin Phase 2 — Firebase Integration. Start with Step 2.1 — Firebase setup instructions."

---

*HomeSec Master Prompt — v1.0 | Generated for Cursor IDE*
