# Project Context

## Purpose
AracYakit (Fuel Cost Calculator) is a mobile application that helps users calculate the fuel cost for trips between Turkish cities. Users input their origin and destination cities, vehicle fuel consumption rate, and current fuel price to get accurate trip cost estimates.

## Tech Stack
- Flutter (Dart) - Cross-platform mobile framework
- Material Design 3 - UI/UX design system
- Google Fonts (Plus Jakarta Sans) - Typography
- Material Symbols - Iconography

## Project Conventions

### Code Style
- Follow official Dart style guide
- Use meaningful Turkish variable names where appropriate for domain concepts
- Keep consistent indentation (2 spaces)
- Organize code with clear separation of concerns (widgets, models, services)

### Architecture Patterns
- Clean Architecture approach (presentation, domain, data layers)
- State management TBD (Provider, Riverpod, or Bloc)
- Repository pattern for data access
- Service layer for business logic (distance calculation, cost estimation)

### Testing Strategy
- Unit tests for business logic (calculations)
- Widget tests for UI components
- Integration tests for user flows
- Aim for >80% code coverage on core logic

### Git Workflow
- Feature branches from main
- Descriptive commit messages in English
- PR reviews before merge

## Domain Context
- Turkish cities and provinces (81 provinces)
- Distance calculation between cities (requires city distance data/API)
- Fuel consumption metrics (L/100km standard in Turkey)
- Turkish Lira (₺/TL) currency formatting

## Important Constraints
- Must work offline for basic calculations (distance data may be cached)
- Responsive design for various mobile screen sizes
- Support for both light and dark themes
- Turkish language UI

## External Dependencies
- Distance calculation API or dataset (e.g., Google Distance Matrix API or static city distance database)
- Optional: Fuel price API for real-time pricing
