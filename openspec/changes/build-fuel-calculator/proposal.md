# Change: Build Fuel Cost Calculator Mobile App

## Why
Users need a simple, intuitive mobile app to calculate the fuel costs for trips between Turkish cities. Currently, travelers must manually calculate these costs, which requires knowing distances between cities, their vehicle's fuel consumption, and performing arithmetic. This app automates the entire process, providing instant and accurate cost estimates based on real-world parameters.

## What Changes
- **NEW**: Complete Flutter mobile application with two main screens (Journey Planner and Results)
- **NEW**: City selection interface for origin and destination (81 Turkish provinces)
- **NEW**: Distance calculation system between cities  
- **NEW**: Fuel consumption input and cost calculation engine
- **NEW**: Modern, responsive UI matching provided design specifications
- **NEW**: Dark theme support with glassmorphism effects
- **NEW**: Turkish language localization throughout the app

## Impact
### Affected specs
- `ui-journey-planner` (NEW) - Main input screen for trip planning
- `ui-journey-results` (NEW) - Results and calculation details screen
- `calculation-engine` (NEW) - Core cost calculation logic
- `city-data` (NEW) - Turkish city database and distance matrix

### Affected code
- New Flutter project scaffold
- `lib/screens/` - Journey planner and results screens
- `lib/widgets/` - Reusable UI components
- `lib/services/` - Calculation and data services
- `lib/models/` - Data models for cities, trips, calculations
- `lib/theme/` - Custom theme configuration
- `assets/` - City data, images, font configuration

## Technical Approach
The app will be built following Flutter best practices with:
- Material Design 3 components styled to match the provided designs
- Clean separation between UI (widgets), business logic (services), and data (models/repositories)
- StatefulWidget for form management on journey planner screen
- Offline-first approach with bundled city distance data
- Responsive layout adapting to different screen sizes
