# TheLivry Mobile App

A Flutter-based on-demand delivery platform that connects users who need packages delivered with partner riders. The app supports two modes — **User** (customer) and **Partner** (delivery rider) — within a single codebase.

---

## Table of Contents

- [Tech Stack](#tech-stack)
- [Architecture Overview](#architecture-overview)
- [Project Structure](#project-structure)
- [Features: What is Done](#features-whats-done)
- [Features: What is Left / In Progress](#features-whats-left--in-progress)
- [Environment Setup](#environment-setup)
- [Running the App](#running-the-app)
- [GraphQL Code Generation](#graphql-code-generation)
- [Known Issues & TODOs](#known-issues--todos)

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter (Dart, SDK ^3.5.4) |
| State Management | Riverpod (`flutter_riverpod ^3.0.3`) |
| API Layer | GraphQL (`graphql_flutter ^5.2.1`) |
| Code Generation | `graphql_codegen ^3.0.0` + `build_runner` |
| Maps | Mapbox Maps Flutter (`mapbox_maps_flutter ^2.11.0`) |
| Location | Geolocator (`geolocator ^14.0.2`) |
| Local DB | SQLite via `sqflite ^2.4.2` (chat persistence) |
| Auth | `local_auth ^3.0.0` (biometric), `google_sign_in ^7.2.0` |
| Local Storage | `shared_preferences ^2.5.3` |
| Font | Inter (400 / 500 / 600 / 700 / 800 weights) |

Backend: `https://thelivry-backend.onrender.com/graphql` (HTTP + WebSocket subscriptions)

---

## Architecture Overview

```
lib/
├── main.dart               # App entry point, routing bootstrap, token check
├── navigation.dart         # Global NavigatorKey
├── route.dart              # Named route map
├── theme.dart              # App-wide MaterialTheme
│
├── layout/                 # Shell / scaffold layouts (tab bar wrappers)
│   ├── home.dart           # User tab layout (Home, Deliveries, Chats, Profile)
│   └── partner.dart        # Partner tab layout (Home, Deliveries, Wallet, Chats, Profile)
│
├── screens/                # Full-page screens
│   ├── auth/               # Authentication screens
│   ├── user/               # User-facing delivery screens
│   ├── partner/            # Partner (rider) screens + KYC
│   ├── chat/               # Chat / inbox screens
│   └── profile/            # Profile management screens
│
├── providers/              # Riverpod state providers
├── graphql/                # GraphQL client setup + .gql operation files
├── generated/              # Auto-generated Dart code from graphql_codegen
├── db/                     # SQLite helpers (chat offline cache)
├── services/               # Business logic services (biometric auth)
├── widgets/                # Reusable UI components
├── utils/                  # Helper utilities (currency, date format, initials)
└── validator/              # Form validators (auth token expiry checker)
```

### Data Flow

```
UI Widget
  └─▶ Riverpod Provider  (reads/mutates state)
        └─▶ GraphQLClient (HTTP or WebSocket)
              └─▶ Backend (thelivry-backend.onrender.com)
                    └─▶ Response updates Provider state → UI rebuilds
```

Real-time events (offers, delivery status, chat messages) flow via **WebSocket subscriptions** and are pushed live into Riverpod notifiers. Chat messages are additionally persisted to **SQLite** for offline access.

---

## Project Structure

### Screens

| Path | Description |
|---|---|
| `screens/getting_started.dart` | Onboarding / splash screen |
| `screens/map.dart` | Standalone map screen |
| **Auth** | |
| `screens/auth/login.dart` | Login (email/password + Google + biometric) |
| `screens/auth/signup.dart` | Registration |
| `screens/auth/verify.dart` | OTP verification |
| `screens/auth/verify_creds.dart` | Verify email / phone credentials |
| `screens/auth/forgot_password.dart` | Forgot password flow |
| `screens/auth/reset_password.dart` | Reset password with OTP |
| `screens/auth/reset_pw_success.dart` | Reset success confirmation |
| `screens/auth/signup_success.dart` | Signup success screen |
| `screens/auth/account_locked.dart` | Account locked notice |
| **User** | |
| `screens/user/home.dart` | User home (delivery type selection) |
| `screens/user/deliveries.dart` | Active + past deliveries list |
| `screens/user/search_driver.dart` | Search for available drivers |
| `screens/user/notification.dart` | Notification centre |
| `screens/user/delivery/request_delivery.dart` | Create new delivery request |
| `screens/user/delivery/details.dart` | Delivery detail view |
| `screens/user/delivery/ongoing.dart` | Ongoing delivery tracker |
| `screens/user/delivery/tracking_pd.dart` | Package delivery tracking |
| `screens/user/delivery/order_created.dart` | Order created confirmation |
| `screens/user/delivery/confirm_payment.dart` | Payment confirmation |
| `screens/user/delivery/successful_payment.dart` | Payment success screen |
| `screens/user/delivery/rider_arrived.dart` | Rider arrived notification |
| `screens/user/delivery/rider_at_pickup.dart` | Rider at pickup screen |
| `screens/user/delivery/delivered_and_rating.dart` | Delivery complete + rating |
| `screens/user/delivery/cancel_order.dart` | Cancel order screen |
| `screens/user/delivery/decline_offer.dart` | Decline rider offer |
| `screens/user/delivery/call_page.dart` | Call rider page |
| `screens/user/delivery/rider_unavailble.dart` | No riders available |
| **Partner (Rider)** | |
| `screens/partner/home.dart` | Partner home dashboard |
| `screens/partner/delivery/delivery.dart` | Partner deliveries list |
| `screens/partner/delivery/details.dart` | Partner delivery details |
| `screens/partner/delivery/package_information_details.dart` | Package info |
| `screens/partner/wallet.dart` | Wallet screen *(stub — empty)* |
| **KYC (Partner Onboarding)** | |
| `screens/partner/kyc.dart` | KYC intro |
| `screens/partner/kyc_list.dart` | KYC steps overview |
| `screens/partner/kyc_personal_details.dart` | Personal details form |
| `screens/partner/kyc_id_documents.dart` | ID document upload |
| `screens/partner/kyc_transportation_type.dart` | Vehicle type + details |
| `screens/partner/kyc_operation_area.dart` | Operation area + schedule |
| `screens/partner/kyc_availability.dart` | Availability time picker |
| `screens/partner/kyc_detail_submitted.dart` | KYC submitted screen |
| `screens/partner/kyc_detailsubmitted_popup.dart` | KYC submitted popup |
| **Chat** | |
| `screens/chat/chat_inbox.dart` | Chat inbox (list of DMs) |
| `screens/chat/chat.dart` | Chat message thread |
| **Profile** | |
| `screens/profile/profile.dart` | Profile overview |
| `screens/profile/personal_info.dart` | Edit personal information |
| `screens/profile/change_password.dart` | Change password |
| `screens/profile/switch_profile.dart` | Switch between User/Partner mode |
| `screens/profile/support.dart` | Support options |
| `screens/profile/chat_support.dart` | Chat support *(stub — empty)* |
| `screens/profile/faq.dart` | FAQ list |
| `screens/profile/faq_detail.dart` | FAQ detail view |

### Providers (Riverpod)

| Provider | Purpose |
|---|---|
| `userProvider` | Current logged-in user data (decoded from JWT) |
| `selectedIndexProvider` | Active bottom-nav tab index |
| `selectedDeliveryTabProvider` | Active/past deliveries tab |
| `dmsProvider` | List of chat DM conversations |
| `chatChangesProvider` | Live WebSocket stream of chat events |
| `messagesByDmProvider` | Messages for a specific DM (family provider) |
| `chatDbProvider` | SQLite DB instance per mode (user/partner) |
| `chatBootstrapProvider` | Eagerly initializes chat on startup |
| `kycProvider` | Partner KYC records |
| `partnerModeProvider` | Whether user is in partner (rider) mode |
| `currentAddressProvider` | Cached address / location for deliveries |
| `partnerProvider` | Partner detail data |
| `deliveryProvider` | Active delivery state |

### GraphQL Operations

| Domain | Queries | Mutations | Subscriptions |
|---|---|---|---|
| Auth | `getMe` | `login`, `register`, `googleAuth`, `forgotPassword`, `resetPassword`, `sendOtp`, `verifyOtp`, `refreshTokens`, `changePassword`, `createPassword`, `deletedAccount` | — |
| Delivery | `getAllUserDeliveries`, `getAllPartnerDeliveries`, `getDelivery` | `createDelivery`, `updateDelivery`, `cancelDelivery`, `generatePaymentDetails` | `deliveryChange`, `deliveryChangeById` |
| Offer | `getAllOffersByDelivery`, `getPartnerOfferByDelivery` | `createOffer`, `acceptOfferUser`, `acceptOfferPartner`, `rejectOfferUser`, `rejectOfferPartner`, `updateOfferPriceUser`, `updateOfferPricePartner` | `offerChange`, `offerChangeByDelivery`, `offerChangeById` |
| Chat | `getUserDeliveryDms`, `getMessageByDm` | `sendDeliveryChatMessage`, `createDm`, `readChatMessage` | `chatChange` |
| KYC | `getAllUserKyc` | `createKyc`, `updateKyc` | — |
| User | `getMe` | `updateMe`, `registerDeviceToken`, `unregisterDeviceToken` | — |
| Partner | — | `updatePartnerDetail` | — |

---

## Features: Whats Done

### Authentication
- [x] Email/password login and registration
- [x] Google Sign-In (OAuth)
- [x] OTP verification (email + phone)
- [x] Forgot password / reset password flow
- [x] Account locked screen
- [x] JWT token storage (`shared_preferences`)
- [x] Token expiry check on app launch (auto-redirect to login)
- [x] Token refresh via `refreshTokens` mutation
- [x] Biometric (fingerprint / Face ID) login with stored credentials
- [x] Auth validation middleware (`AuthValidator` widget wrapping whole app)

### User — Delivery Flow
- [x] Getting started / onboarding screen
- [x] Home screen with delivery type selection (Package Delivery, Shop & Deliver)
- [x] Create delivery request (pick-up, drop-off, package details, recipient info)
- [x] View all deliveries (active + history tabs, paginated)
- [x] Delivery detail screen (full info, offer timeline)
- [x] Ongoing delivery status tracking
- [x] Order created confirmation
- [x] Offer negotiation (accept / decline / counter)
- [x] Payment generation and confirmation
- [x] Rider arrival + pickup acknowledgement screens
- [x] Delivery completion + rating
- [x] Order cancellation
- [x] Real-time delivery status updates via GraphQL subscription
- [x] Real-time offer updates via GraphQL subscription

### Partner (Rider) — Delivery Flow
- [x] Partner home dashboard
- [x] Partner deliveries list (active + history)
- [x] Full delivery detail screen (package info, stops, items)
- [x] Accept / reject delivery offers
- [x] Update offer price (negotiation)
- [x] Real-time offer and delivery subscriptions
- [x] Package information detail view

### KYC / Partner Onboarding
- [x] KYC overview list screen
- [x] Personal details form (name, DOB, gender, blood group, emergency number)
- [x] ID document upload (NIN / International Passport, issue/expiry dates, photos)
- [x] Transportation type registration (vehicle type, color, year, registration, weight class, photos)
- [x] Operation area configuration (state, LGA, region)
- [x] Availability schedule (day + time slots)
- [x] KYC submission confirmation screens

### Chat
- [x] Chat inbox (list of delivery-linked DMs)
- [x] Chat message thread with send/receive
- [x] Real-time messaging via WebSocket subscription
- [x] Message read receipts
- [x] SQLite offline cache for DMs and messages (paginated)
- [x] Separate DB per mode (user vs partner)
- [x] Create new DM linked to a delivery
- [x] Chat bootstrapped eagerly at app start

### Profile
- [x] Profile overview (name, email, phone, ratings, delivery counts)
- [x] Edit personal information
- [x] Change password
- [x] Switch between User and Partner mode
- [x] FAQ list + detail screen
- [x] Support screen
- [x] Account deletion (mutation wired to backend)

### Map & Location
- [x] Mapbox integration (access token via `--dart-define`)
- [x] Location picker widget
- [x] Address search / select location screen
- [x] Cached address provider (persists last-used address)
- [x] Geolocator for device GPS

### Infrastructure & DevEx
- [x] GraphQL client with HTTP + WebSocket link split
- [x] Auth link (attaches Bearer token to every request)
- [x] Debug logging link (logs all GQL ops in debug mode)
- [x] Error link with toast notifications for GQL + network errors
- [x] Code-generated typed GraphQL operations (`graphql_codegen`)
- [x] `build.yaml` config for codegen
- [x] `gql.sh` helper script to pull latest schema
- [x] Custom toast service (`ToastService` / `ToastType`)
- [x] Inter font family (5 weights)
- [x] App icons configured for Android and iOS (`flutter_launcher_icons`)
- [x] Portrait + landscape orientation support
- [x] Push notification device token registration/unregistration

---

## Features: Whats Left / In Progress

### Wallet Screen (Partner)
- The `WalletScreen` exists but is **completely empty** — no UI, no data.
- Needs: balance display, transaction history, withdrawal flow, payment account setup.
- Backend has `Account`, `AccountStatus`, and `generatePaymentDetails` — foundation exists.

### Chat Support Screen
- `ChatSupportScreen` is a **stub** — empty column with no content.
- Needs: integration with a support chat channel (likely a `Support` type DM per the schema `ChatType` enum).

### KYC Routes Not Registered
- All KYC screens exist and are fully built, but their **named routes are commented out** in `route.dart`.
- The partner layout also has the KYC import commented out.
- Action needed: uncomment KYC routes and wire the partner onboarding flow end-to-end.

### Search Driver Screen
- `search_driver.dart` is built but its route (`SearchDriver.route`) is **commented out** in `route.dart`.
- Needs to be re-enabled and tested.

### Push Notifications
- `NotificationScreen` exists but likely only shows a static list.
- Push notification **device token registration** is wired (`registerDeviceToken` mutation exists), but **FCM / APNs setup** (Firebase `google-services.json` / `GoogleService-Info.plist`) is not present in the repo.
- Needs: Firebase project setup, notification handling on foreground/background/terminated states.

### Partner Mode Routing on Launch (Bug)
- In `main.dart`, if `partnerMode == true`, the app routes to `/auth/login` instead of `/partner`.
- A logged-in partner should land on `/partner`, not the login screen.

### Biometric Credential Storage Security
- `BiometricAuthService` stores email + password in **plain `SharedPreferences`** (unencrypted).
- Should be replaced with `flutter_secure_storage` for production security.

### GraphQL Cache Persistence
- Currently using `InMemoryStore` — cache is lost on app restart.
- Consider `HiveStore` (from `graphql_flutter`) for persistent caching of queries.

### App Localization / i18n
- All strings are hardcoded in English. No `l10n` setup present.

### Deep Linking
- No deep link or universal link configuration found.
- Useful for password reset emails (OTP links), order sharing, etc.

### Image / File Upload
- KYC screens reference `packageUrl`, `photoUrl`, `recieptUrl` fields.
- No file picker or upload service is wired (no `image_picker` or S3/Cloudinary integration in `pubspec.yaml`).
- KYC screens likely need a complete file upload mechanism.

### Shop & Deliver — Full Partner Side
- The user side of "Shop & Deliver" has widgets (`shop_and_deliver/`), but the full partner-side flow for managing items, confirming costs, and marking stop statuses needs end-to-end verification.

### Rating / Review Submission
- `delivered_and_rating.dart` exists on the user side. Ensure the partner rating mutation is also wired (`userRating`, `partnerRating` fields on `Delivery`).

### Unit & Widget Tests
- Only `test/widget_test.dart` (default Flutter test) and `test/services/biometric_auth_service_test.dart` exist.
- Coverage is minimal — no integration tests, no GraphQL mock tests.

### CI/CD Pipeline
- No GitHub Actions workflow or CI configuration.
- Recommend adding: lint check, `flutter test`, build artifact generation for PRs.

---

## Environment Setup

### Prerequisites
- Flutter SDK `^3.5.4`
- Dart SDK `^3.5.4`
- A Mapbox account with a public access token

### 1. Install dependencies

```bash
flutter pub get
```

### 2. Run GraphQL code generation

```bash
dart run build_runner build
```

Or to watch for changes:

```bash
dart run build_runner watch --delete-conflicting-outputs
```

To refresh the GraphQL schema from the backend:

```bash
bash gql.sh
# Then re-run build_runner
```

---

## Running the App

The Mapbox token is injected at build time via `--dart-define`:

```bash
flutter run --dart-define=ACCESS_TOKEN=<your_mapbox_token>
```

For a specific device:

```bash
flutter run -d <device_id> --dart-define=ACCESS_TOKEN=<your_mapbox_token>
```

### Android
Ensure your `android/local.properties` and `android/app/build.gradle` are configured. Mapbox SDK for Android may require an additional token in `~/.gradle/gradle.properties`:

```
MAPBOX_DOWNLOADS_TOKEN=sk.xxx
```

### iOS
Run `pod install` inside the `ios/` directory after `flutter pub get`.

---

## GraphQL Code Generation

Operations are defined as `.gql` files under `lib/graphql/`:

```
lib/graphql/
├── auth/       mutations.gql, queries.gql
├── chat/       mutations.gql, queries.gql, subscriptions.gql
├── delivery/   mutations.gql, queries.gql, subscriptions.gql
├── kyc/        mutations.gql, queries.gql
├── offer/      mutations.gql, queries.gql, subscriptions.gql
├── partner/    mutations.gql
├── user/       mutations.gql, queries.gql
└── schema.graphql
```

Generated Dart code is placed in `lib/generated/`. **Never edit generated files manually.**

---

## Known Issues & TODOs

| # | Issue | Severity |
|---|---|---|
| 1 | Partner mode on launch routes to login instead of /partner | High |
| 2 | KYC routes commented out — partner onboarding flow broken | High |
| 3 | Wallet screen is an empty stub | Medium |
| 4 | Chat Support screen is an empty stub | Medium |
| 5 | Biometric stores password in plaintext SharedPreferences | Medium |
| 6 | No file upload integration for KYC document photos | Medium |
| 7 | Push notifications not configured (no Firebase setup) | Medium |
| 8 | Search Driver route commented out | Low |
| 9 | No CI/CD pipeline | Low |
| 10 | Minimal test coverage | Low |

---

## Contributing

1. Branch off `master`
2. Run `dart run build_runner build` after changing any `.gql` files
3. Follow the existing Riverpod provider pattern for new state
4. Run `flutter analyze` before submitting a PR
