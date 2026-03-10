# WayaQuick Flutter

A fintech Flutter application built with modern architecture.

## Architecture

- **State Management**: Riverpod
- **Pattern**: Clean Architecture (Data → Domain → Presentation)

## Progress

### ✅ Completed
- Android module migrated to Kotlin DSL

### 🚧 In Progress

#### Core Setup
- [ ] Flutter & Dart upgrade to latest stable
- [ ] Dependencies upgrade
- [ ] Design system & reusable components
- [ ] Core network module (Dio + flutter_secure_storage)
  - Token auth & refresh
  - Proper error handling
- [ ] Environment variables handling

#### Feature Migration
Restructure each feature to Clean Architecture layers:

| Feature            | API Service | Repository | DI | Controller Refactor |
|--------------------|-------------|------------|----|---------------------|
| Auth               | ⬜           | ⬜          | ⬜  | ⬜                   |
| KYC                | ⬜           | ⬜          | ⬜  | ⬜                   |
| Wallet             | ⬜           | ⬜          | ⬜  | ⬜                   |
| Payment Link       | ⬜           | ⬜          | ⬜  | ⬜                   |
| Plan Subscriptions | ⬜           | ⬜          | ⬜  | ⬜                   |
| Others             | ⬜           | ⬜          | ⬜  | ⬜                   |

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   ├── network/          # Dio, interceptors, error handling
│   ├── storage/          # flutter_secure_storage wrapper
│   ├── theme/            # Design system
│   └── utils/
├── features/
│   └── [feature]/
│       ├── data/         # Models, API services, repositories impl
│       ├── domain/       # Entities, repositories interface, use cases
│       └── presentation/ # Controllers (Riverpod), UI, state
└── main.dart
```

## Getting Started

```bash
flutter pub get
flutter run --flavor dev
```

## Flavors

- `dev` - Development
- `staging` - Staging
- `prod` - Production
