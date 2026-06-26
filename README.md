# Task Manager

Task Manager is a Flutter application for creating, tracking, and managing tasks and projects. The project follows a feature-based **Clean Architecture** with a clear separation between presentation, domain, and data layers, making the codebase modular, maintainable, and easy to scale.

## Project Overview

The application is organized around feature modules, where each feature contains its own presentation, domain, and data layers.

In addition to its modular architecture, the application provides:

* **Offline-first support** using Hive, allowing users to access and manage their tasks even without an internet connection.
* **Persistent local storage** to cache projects and tasks for a seamless user experience.
* **Light and Dark theme support** with dynamic theme switching.
* **Smooth animations and loading effects** for a polished user experience.
* **Cubit (flutter_bloc)** for predictable and reactive state management.

Project structure:

* **Presentation** contains the UI, widgets, and Cubits responsible for state management.
* **Domain** contains business entities, repository contracts, and use cases.
* **Data** contains repository implementations, models, and data sources.
* **Core** contains shared infrastructure such as routing, dependency injection, theming, constants, and utilities.
* **Services** contains reusable integrations like Hive, secure storage, and API communication.

## Architecture

The project follows **Clean Architecture** with **Cubit (flutter_bloc)** for presentation state management.

### Presentation

Located inside each feature's `presentation` folder.

Responsibilities:

* Screens, dialogs, and reusable widgets
* Handling user interactions
* Displaying UI based on Cubit states
* State management using Cubit

### Domain

Located inside each feature's `domain` folder.

Responsibilities:

* Business entities
* Repository abstractions
* Use cases
* Business rules independent of Flutter and external frameworks

### Data

Located inside each feature's `data` folder.

Responsibilities:

* Repository implementations
* Models
* Local and remote data sources
* Mapping between models and domain entities

### Shared Infrastructure

The project also includes shared layers:

#### core/

Contains shared application infrastructure:

* Routing
* Dependency Injection
* Themes
* Constants
* Utilities

#### services/

Contains reusable services and integrations:

* Hive integration
* Secure Storage
* API communication

## Features

* Create, and delete tasks
* Create, and delete projects
* Organize tasks into projects
* Offline-first experience with Hive local caching
* Persistent local storage
* Authentication flow scaffold
* Light and Dark theme support
* Smooth animations and loading effects
* Cubit (flutter_bloc) state management
* Modular feature-based architecture
* Responsive Flutter UI

## Tech Stack

* Flutter
* Dart
* flutter_bloc (Cubit)
* Hive
* flutter_secure_storage
* Clean Architecture

## Folder Structure

### Root

* **android/** – Android-specific project files
* **ios/** – iOS-specific project files
* **assets/** – Images, fonts, and other static resources
* **lib/** – Main application source code
* **test/** – Unit and widget tests

### lib/

* **main.dart** – Application entry point
* **app_initialize.dart** – App initialization logic
* **splash_screen.dart** – Initial splash/loading screen

#### core/

Shared application infrastructure.

* constants/
* di/
* routes/
* theme/
* utils/

#### features/

Feature-based modules.

Each feature follows the same architecture:

```text
feature/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
│
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
│
└── presentation/
    ├── cubits/
    ├── pages/
    └── widgets/
```

Current features include:

* authentication
* tasks
* profile
* main_navigation

#### services/

Reusable external services.

* api_service.dart
* hive_service.dart
* secure_storage_service.dart

#### widgets/

Reusable UI components shared across multiple features.

## Prerequisites

* Flutter SDK (Stable)
* Android Studio or Xcode (optional for emulator/device testing)

## Setup

Clone the repository:

```bash
git clone <repo-url>
cd task_manager
```

Install dependencies:

```bash
flutter pub get
```

Generate code (if needed):

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Running

Run the application:

```bash
flutter run
```

Run on a specific device:

```bash
flutter run -d emulator
```

## Building

Build Android APK:

```bash
flutter build apk
```

Build iOS:

```bash
flutter build ios
```
