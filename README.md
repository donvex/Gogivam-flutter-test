# mobile_frontend_test_template_gogivan

Gogivan test

## Why flutter for web developement

Cross-platform development with single codebase, fast development cycle, and native performance for web applications.

## why clean architecture

Separates business logic from UI, improves testability, maintainability, and follows SOLID principles for scalable code.

## Why riverpod

Type-safe state management, better testing support, compile-time safety, and improved dependency injection over Provider.
The main reason is testing. It's the best for me compare to other technologie

## Why docker for deployement 

Consistent deployment environment, easy scaling, isolated containers, and simplified CI/CD pipeline management.

## How to run project

read DOCKER_DEPLOYMENT.md

### Using Docker
```bash
# Build and run with docker-compose
if linux sudo docker compose up --build
if windows docker compose up --build
```


## How to test

```bash
# Run all tests
flutter test

# Test specific file
flutter test test/unit/format_date_test.dart
flutter test test/unit/percent_test.dart
flutter test test/widget_test.dart
```