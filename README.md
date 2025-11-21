# Farm App (Flutter + Riverpod)

A cross‑platform mobile & desktop application built with **Flutter** and **Riverpod**, designed for managing farms through a secure authentication system.  
This application integrates directly with the backend API:

```
https://api.ms27.my.id
```

The project includes authentication (login & register) and farm listing with detail views.

---

## Features

### Authentication
- **Login**
- **Register**
- Secure token handling with access token and optional refresh token

### Farm Management
- **Farm List** — fetched from `/v1/farm`
- **Farm Detail** — read‑only information of a selected farm
- Auto‑navigation after login
- Logout support (clears stored authentication state)

### State Management
- Fully implemented using **Riverpod (StateNotifier + Provider)**

### Supported Platforms
- Android
- Linux Desktop
- Windows Desktop
- macOS Desktop
- Flutter Web

*(All platform folders included in this project for easier multi‑platform building.)*

---

## Project Structure

```
lib/
 ├─ main.dart
 ├─ app.dart
 ├─ core/
 │   ├─ api_config.dart
 │   └─ http_client_provider.dart
 ├─ features/
 │   ├─ auth/
 │   │   ├─ domain/
 │   │   ├─ data/
 │   │   ├─ providers/
 │   │   └─ presentation/
 │   └─ farm/
 │       ├─ domain/
 │       ├─ data/
 │       ├─ providers/
 │       └─ presentation/
```

---

## API Endpoints Used

### Authentication
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/v1/auth/login?withRefreshToken=true` | Login & get access token (and refresh token) |
| POST | `/v1/auth/register` | Register user |
| GET | `/v1/auth/me` | Get authenticated user (optional) |

### Farms
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/v1/farm` | Get farms for authenticated user |
| GET | `/v1/farm/{id}` | Get farm detail (client-side from list result) |

---

## How to Run

### 1. Install dependencies

```bash
flutter pub get
```

### 2. Run on Linux Desktop

```bash
flutter run -d linux
```

### 3. Run on Android Emulator

Start your emulator first:

```bash
flutter devices
flutter run -d android
```

### 4. Run on Chrome (Web)

```bash
flutter run -d chrome
```

---

## Environment Variables

This app uses a fixed API base URL defined in:

```
lib/core/api_config.dart
```

Modify this file if you want to switch environments.

