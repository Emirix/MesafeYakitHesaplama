## Context
This is a greenfield Flutter mobile application for calculating fuel costs between Turkish cities. The app requires:
- Clean architecture with clear separation of concerns
- Offline-first capability with bundled city distance data
- Modern UI matching specific design mockups
- Accurate fuel cost calculations

Key stakeholders: Turkish drivers planning road trips

Technical constraints:
- Must support both Android and iOS
- Should work without internet connectivity for core features
- UI must precisely match provided Figma/design exports
- Performance: render time <16ms for smooth 60fps

## Goals / Non-Goals

### Goals
- Deliver a production-ready MVP with journey planning and cost calculation features
- Provide accurate distance data for all 81 Turkish provinces
- Implement pixel-perfect UI matching design specifications
- Enable offline usage with all essential features

### Non-Goals
- Real-time traffic data or route optimization (future enhancement)
- Multi-stop trip planning (single origin-destination only for MVP)
- Fuel price API integration (manual entry for MVP)
- User accounts or trip history persistence (future enhancement)
- Alternative route suggestions (single route calculation for MVP)

## Decisions

### Decision 1: Static Distance Data vs. API
**Choice**: Bundle a static distance matrix in the app

**Rationale**:
- Enables offline-first functionality (critical requirement)
- 81 provinces = 6,560 distance pairs (manageable data size ~50-100KB)
- Distances between cities are relatively static
- Eliminates API costs and latency
- Can be updated via app updates

**Alternatives considered**:
- Google Distance Matrix API: Rejected due to cost, network dependency, and API key management
- OpenStreetMap Routing: Rejected due to complexity and offline requirement

### Decision 2: State Management - Provider Pattern
**Choice**: Use Flutter's Provider package for state management

**Rationale**:
- Simple app with limited state complexity
- Provider is officially recommended by Flutter team
- Low learning curve for future maintainers
- Sufficient for form state and calculation results
- Easy to test

**Alternatives considered**:
- Riverpod: Overkill for this scope, adds learning curve
- Bloc: Too much boilerplate for simple use case
- GetX: Prefer official Flutter solutions

### Decision 3: Distance Data Format
**Choice**: Dart Map with province code pairs as keys

**Example**:
```dart
const distances = {
  'istanbul-ankara': 450,
  'istanbul-izmir': 340,
  // ...
};
```

**Rationale**:
- Fast lookups O(1)
- Type-safe with code generation
- Easy to maintain and audit
- Bidirectional lookup with simple key normalization

**Alternatives considered**:
- JSON file: Extra parsing overhead
- SQLite database: Overkill for read-only static data
- CSV: Parsing complexity

### Decision 4: UI Implementation - Material 3 with Custom Styling
**Choice**: Use Flutter Material 3 widgets with ThemeData customization and occasional Container/BoxDecoration for specific design elements

**Rationale**:
- Leverages Flutter's built-in widgets for accessibility and platform conventions
- ThemeData provides centralized styling
- Custom containers only where Material components don't match design (e.g., glassmorphism effects)
- Easier maintenance than fully custom widgets

**Alternatives considered**:
- Fully custom widgets: Rejected due to accessibility concerns and implementation time
- Third-party UI kit: Rejected to avoid dependencies and maintain design control

## Risks / Trade-offs

### Risk: Distance Data Accuracy
**Issue**: Static distance data may not reflect real road distances accurately  
**Mitigation**: Source data from reliable mapping service (Google Maps, TomTom) and validate sample routes manually  
**Acceptance**: MVP uses best available static data; can improve with API in future

### Trade-off: Hardcoded vs. Dynamic City List
**Choice**: Hardcode 81 Turkish provinces in code  
**Pro**: Simple, fast, no parsing overhead  
**Con**: Requires app update to add cities  
**Justification**: Province list is stable (rarely changes), simplicity favored for MVP

### Risk: Design-to-Flutter Pixel Perfection
**Issue**: HTML/CSS designs may not translate exactly to Flutter widgets  
**Mitigation**: Use design files as reference, prioritize visual intent over pixel-perfect recreation  
**Acceptance**: Minor spacing/sizing differences acceptable if overall aesthetic matches

## Migration Plan
N/A - This is a new application with no existing users or data to migrate.

## Data Model

### City
```dart
class City {
  final String code;  // e.g., '34' for Istanbul
  final String name;  // e.g., 'İstanbul'
}
```

### TripInput
```dart
class TripInput {
  final City origin;
  final City destination;
  final double fuelConsumption; // L/100km
  final double fuelPrice;        // TL per liter
}
```

### TripResult
```dart
class TripResult {
  final City origin;
  final City destination;
  final double distance;         // km
  final double estimatedTime;    // hours
  final double totalCost;        // TL
  final double fuelNeeded;       // liters
}
```

## Calculation Algorithm
```dart
double calculateFuelCost({
  required double distance,      // km
  required double consumption,   // L/100km
  required double pricePerLiter, // TL/L
}) {
  final litersNeeded = (distance / 100) * consumption;
  return litersNeeded * pricePerLiter;
}
```

## Open Questions
1. ✅ Should we include estimated travel time? **Decision: Yes, use average speed assumption (100 km/h)**
2. ✅ Which fuel types to support for MVP? **Decision: Single fuel type for MVP, add selector in future**
3. Should we add a share feature to results screen? **Decision: Yes, include share button but implement in post-MVP**
4. Do we need app analytics? **Decision: Defer to post-MVP discussion**
