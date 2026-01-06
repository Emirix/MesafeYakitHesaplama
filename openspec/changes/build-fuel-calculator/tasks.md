## 1. Project Setup & Configuration
- [x] 1.1 Create new Flutter project with `flutter create arac_yakit`
- [x] 1.2 Configure `pubspec.yaml` with required dependencies (google_fonts, material_symbols_icons, etc.)
- [x] 1.3 Set up project structure (lib/screens, lib/widgets, lib/services, lib/models, lib/theme)
- [x] 1.4 Configure app metadata (name, package identifier, minimum SDK versions)
- [x] 1.5 Add Turkish localization support

## 2. Theme & Design System
- [x] 2.1 Create custom theme file with design token constants (colors, typography, shadows)
- [x] 2.2 Implement dark theme configuration matching design specs
- [x] 2.3 Configure Plus Jakarta Sans font from Google Fonts
- [x] 2.4 Set up Material Symbols icon package
- [x] 2.5 Create reusable styled components (buttons, inputs, cards)

## 3. Data Layer
- [x] 3.1 Create City model class (id, name, province code)
- [x] 3.2 Create Trip model class (origin, destination, distance)
- [x] 3.3 Create Calculation model class (fuel consumption, fuel price, total cost)
- [x] 3.4 Prepare static city distance data (JSON/Dart map with distances between 81 provinces)
- [x] 3.5 Implement CityRepository for accessing city data
- [x] 3.6 Implement DistanceService for retrieving distances between cities

## 4. Business Logic Layer
- [x] 4.1 Create TripCalculationService with cost calculation algorithm
  - Formula: (distance / 100) * fuelConsumption * fuelPrice
- [x] 4.2 Add input validation logic (non-negative numbers, required fields)
- [x] 4.3 Add formatted output logic (currency formatting, unit display)
- [x] 4.4 Write unit tests for calculation service

## 5. Journey Planner Screen (Main Input Screen)
- [x] 5.1 Create JourneyPlannerScreen widget scaffold
- [x] 5.2 Implement header with back button and title
- [x] 5.3 Create hero section with abstract map background image
- [x] 5.4 Build route selection card with origin/destination dropdowns
  - Include dotted line connector between inputs
  - Add appropriate icons (trip_origin, location_on)
- [x] 5.5 Build vehicle info card with fuel consumption and price inputs
  - Number inputs with appropriate icons
  - Grid layout for two-column design
- [x] 5.6 Create bottom action bar with "Calculate Cost" button
- [x] 5.7 Implement form validation and state management
- [x] 5.8 Connect to navigation (route to results screen on button press)

## 6. Journey Results Screen
- [x] 6.1 Create JourneyResultsScreen widget scaffold
- [x] 6.2 Implement header with back button, title, and share button
- [x] 6.3 Display route headline (Origin → Destination) with timestamp
- [x] 6.4 Create route visualization card with map background image
  - Overlay distance and duration statistics
- [x] 6.5 Build cost hero section with large prominent cost display
  - Include decorative background glow effect
  - Add "Economical Route" badge
- [x] 6.6 Create calculation details section with breakdown list
  - Fuel consumption, unit price, fuel type, route type
- [x] 6.7 Implement bottom action buttons (Share, New Calculation)
- [x] 6.8 Add navigation back to planner screen

## 7. Polish & User Experience
- [x] 7.1 Add smooth transitions and animations between screens
- [x] 7.2 Implement loading states during calculations
- [x] 7.3 Add haptic feedback on button interactions
- [x] 7.4 Ensure keyboard dismissal on dropdown selection
- [x] 7.5 Test on multiple screen sizes (small, medium, large phones)
- [x] 7.6 Verify dark theme visual consistency

## 8. Assets & Resources
- [x] 8.1 Add abstract map background images to assets
- [x] 8.2 Configure asset paths in pubspec.yaml
- [x] 8.3 Optimize images for mobile (compress, appropriate resolution)

## 9. Testing & Validation
- [x] 9.1 Test city selection (all 81 provinces accessible)
- [x] 9.2 Verify calculation accuracy with known test cases
- [x] 9.3 Test edge cases (same origin/destination, zero values, very large numbers)
- [x] 9.4 Test navigation flows (planner → results → planner)
- [x] 9.5 Verify all Turkish text displays correctly
- [x] 9.6 Test on Android emulator/device
- [x] 9.7 Test on iOS simulator/device (if applicable)

## 10. Documentation & Deployment Preparation
- [x] 10.1 Write README with setup instructions
- [x] 10.2 Document calculation formulas and assumptions
- [x] 10.3 Add code comments for complex logic
- [x] 10.4 Prepare for app store submission (icons, screenshots, descriptions)
