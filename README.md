# Boozin Fitness App

## Development Environment

This project is built with:
- **Flutter**: 3.32.5 (stable channel)
- **Dart**: 3.8.1
- **Minimum Flutter SDK**: 3.8.1 or higher

## Build Instructions

### Prerequisites

Ensure you have the following installed on your system:
- Flutter SDK 3.32.5 or higher
- Dart 3.8.1 or higher
- Android Studio or VS Code with Flutter extensions
- Android SDK with API level 21 or higher
- Java Development Kit (JDK) 17

### Quick Build Steps

1. **Clone the repository**
```bash
git clone <repository-url>
cd boozin_fitness_app
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Build APK (Recommended)**
```bash
# Using the provided build script
./build-apk.sh

# Or using Flutter directly
flutter build apk --release
```

4. **Install on device**
```bash
adb install -r release/boozin.apk
```

### Build Output

The build process generates a single universal APK file named `boozin.apk` in the `release/` directory. This APK is compatible with all Android architectures (ARM64, ARMv7, x86_64) and is optimized for distribution.

## Project Overview

Boozin Fitness App is a comprehensive Flutter application designed for fitness tracking with seamless health data integration. The application leverages modern Flutter architecture patterns and state management solutions to provide a responsive and intuitive user experience.

### Core Features

- **Health Data Integration**: Real-time synchronization with device health sensors for steps, calories, and other fitness metrics
- **Permission Management**: Intelligent handling of health data permissions with user-friendly prompts
- **Responsive Design**: Adaptive UI that works seamlessly across different screen sizes and orientations
- **Theme Support**: Dynamic dark and light theme switching with system preference detection
- **GetX State Management**: Reactive state management for optimal performance and clean architecture

### Architecture Overview

The application follows a modular architecture pattern using GetX for state management, dependency injection, and route management. This approach ensures maintainable, testable, and scalable code.

## GetX Integration

### State Management System

The application utilizes GetX as its primary state management solution, providing:

- **Reactive Programming**: Observable variables and computed properties for automatic UI updates
- **Dependency Injection**: Service locator pattern for clean dependency management
- **Route Management**: Declarative routing with built-in navigation management
- **Memory Management**: Automatic disposal of controllers and services

### GetX CLI Integration

This project was scaffolded and structured using the GetX CLI tool, which provides:

- **Standardized Architecture**: Consistent folder structure and naming conventions
- **Code Generation**: Automated creation of controllers, views, and bindings
- **Module Organization**: Feature-based module separation for better maintainability

To use GetX CLI for development:

```bash
# Install GetX CLI globally
dart pub global activate get_cli

# Generate new modules
get create page:module_name

# Generate controllers and views
get create controller:controller_name
get create view:view_name
```

## Project Structure

```
lib/
├── main.dart                          # Application entry point
└── app/
    ├── core/                          # Core application services
    │   ├── controllers/               # Global controllers
    │   │   └── permissions_controller.dart
    │   ├── services/                  # Application services
    │   │   └── logger_service.dart
    │   └── widgets/                   # Reusable widgets
    ├── data/                          # Data layer (models, repositories)
    ├── modules/                       # Feature modules
    │   ├── home/                      # Home module
    │   │   ├── bindings/              # Dependency injection
    │   │   │   └── home_binding.dart
    │   │   ├── controllers/           # Business logic
    │   │   │   └── home_controller.dart
    │   │   ├── views/                 # UI components
    │   │   │   └── home_view.dart
    │   │   └── widgets/               # Module-specific widgets
    │   │       ├── fitness_progress_card.dart
    │   │       ├── empty_state_widget.dart
    │   │       └── error_state_widget.dart
    │   ├── splash/                    # Splash screen module
    │   │   ├── bindings/
    │   │   ├── controllers/
    │   │   └── views/
    │   └── health/                    # Health data module
    │       ├── controllers/
    │       │   └── health_controller.dart
    │       └── services/
    ├── routes/                        # Application routing
    │   ├── app_pages.dart            # Route definitions
    │   └── app_routes.dart           # Route constants
    └── theme/                         # Application theming
        ├── app_theme.dart
        └── color_scheme.dart
```

## Google Fit Integration

### Health Data Access

The application integrates with Google Fit and Apple HealthKit through the `health` package, providing:

- **Step Count Tracking**: Real-time step count monitoring with historical data
- **Calorie Calculation**: Active and total calorie burn tracking
- **Data Synchronization**: Automatic sync with device health platforms
- **Permission Handling**: Comprehensive permission management for health data access

### Supported Health Metrics

- **Steps**: Daily step count with historical trends
- **Calories**: Active calories burned and total energy expenditure
- **Distance**: Walking and running distance measurements
- **Heart Rate**: Heart rate monitoring (when available)
- **Sleep Data**: Sleep duration and quality metrics (when available)

### Health Controller Implementation

The `HealthController` manages all health data operations:

```dart
class HealthController extends GetxController {
  // Reactive health metrics
  final steps = 0.obs;
  final calories = 0.obs;
  final distance = 0.0.obs;
  
  // Health data fetching and caching
  Future<void> fetchHealthData() async {
    // Implementation for health data retrieval
  }
}
```

## Dependencies

### Core Dependencies

- **get**: ^4.7.2 - State management, dependency injection, and routing
- **flutter_screenutil**: ^5.9.3 - Responsive design and screen adaptation
- **health**: ^13.1.3 - Health data integration with Google Fit and Apple HealthKit
- **permission_handler**: ^12.0.1 - Runtime permission management
- **google_fonts**: ^6.2.1 - Typography and font management

### UI and Animation

- **flutter_animate**: ^4.5.2 - Smooth animations and transitions
- **flutter_svg**: ^2.2.0 - SVG asset rendering and display
- **cupertino_icons**: ^1.0.8 - iOS-style iconography

### Development Dependencies

- **flutter_test**: SDK - Testing framework
- **flutter_lints**: ^5.0.0 - Code quality and style enforcement
- **change_app_package_name**: ^1.5.0 - Package name modification utility

## CI/CD Pipeline

### Automated Build System

The project includes a comprehensive GitHub Actions workflow for automated building and releasing:

**Workflow Features:**
- Automated testing with Flutter test suite
- Code quality analysis with Flutter analyzer
- Single universal APK generation
- Build artifact storage with 30-day retention
- Automatic release uploads for tagged versions
- Comprehensive build information tracking

**Supported Triggers:**
- Push to main/master branches
- Pull request validation
- Release tag publishing

### Manual Build Process

For local development and testing:

```bash
# Clean build environment
flutter clean

# Install dependencies
flutter pub get

# Generate release APK
flutter build apk --release

# Install on connected device
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

## Development Guidelines

### Code Organization

- Follow GetX architecture patterns for consistent code structure
- Use reactive programming principles with observable variables
- Implement proper error handling and loading states
- Maintain separation of concerns between controllers, views, and services

### Testing Strategy

- Unit tests for business logic in controllers
- Widget tests for UI components
- Integration tests for complete user flows
- Health data mocking for consistent testing

### Performance Optimization

- Lazy loading of health data
- Efficient state management with GetX
- Optimized build configurations
- Memory-conscious resource management

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [GetX Documentation](https://pub.dev/packages/get)
- [GetX CLI Documentation](https://github.com/jonataslaw/get_cli)
- [Health Package Documentation](https://pub.dev/packages/health)
- [Google Fit API Documentation](https://developers.google.com/fit)
- [Apple HealthKit Documentation](https://developer.apple.com/documentation/healthkit)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

### MIT License Summary

The MIT License is a permissive free software license that allows for:
- Commercial use
- Distribution
- Modification
- Private use

The only requirement is that the license and copyright notice must be included with the software.
