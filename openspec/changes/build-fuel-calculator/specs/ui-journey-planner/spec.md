## ADDED Requirements

### Requirement: Journey Planning UI
The application SHALL provide a journey planning screen where users can input trip parameters including origin city, destination city, vehicle fuel consumption, and fuel price.

#### Scenario: Initial screen display
- **WHEN** the user opens the journey planner screen
- **THEN** the screen displays a header with title "Yolculuk Planlayıcı"
- **AND** displays a hero section with an abstract map background
- **AND** displays route selection inputs (origin and destination)
- **AND** displays vehicle information inputs (fuel consumption and fuel price)
- **AND** displays a "Maliyet Hesapla" (Calculate Cost) button

#### Scenario: City selection for origin
- **WHEN** the user taps the origin city dropdown
- **THEN** the system displays a list of all 81 Turkish provinces
- **AND** allows the user to select one province
- **WHEN** a province is selected
- **THEN** the dropdown displays the selected province name

#### Scenario: City selection for destination
- **WHEN** the user taps the destination city dropdown
- **THEN** the system displays a list of all 81 Turkish provinces
- **AND** allows the user to select one province
- **WHEN** a province is selected
- **THEN** the dropdown displays the selected province name

#### Scenario: Fuel consumption input
- **WHEN** the user taps the fuel consumption input field
- **THEN** the system displays a numeric keyboard
- **AND** accepts decimal values representing liters per 100 kilometers
- **AND** displays placeholder text "6.5" as an example

#### Scenario: Fuel price input
- **WHEN** the user taps the fuel price input field
- **THEN** the system displays a numeric keyboard
- **AND** accepts decimal values representing Turkish Lira per liter
- **AND** displays placeholder text "42.50" as an example

#### Scenario: Form validation on calculate
- **WHEN** the user taps "Maliyet Hesapla" button
- **AND** any required field is empty or invalid
- **THEN** the system SHALL prevent navigation to results
- **AND** SHALL indicate which fields require valid input

#### Scenario: Successful calculation trigger
- **WHEN** the user taps "Maliyet Hesapla" button
- **AND** all required fields are filled with valid values
- **THEN** the system SHALL calculate the trip cost
- **AND** SHALL navigate to the journey results screen with calculated data

### Requirement: Visual Design Consistency
The journey planner UI SHALL match the provided design specifications including colors, typography, spacing, and iconography.

#### Scenario: Dark theme styling
- **WHEN** the journey planner screen is displayed
- **THEN** the background color SHALL be #111621 (background-dark)
- **AND** card surfaces SHALL be #1e232e (surface-dark)
- **AND** input fields SHALL have background #2a2f3d (input-dark)
- **AND** the primary accent color SHALL be #195de6 (primary blue)
- **AND** text SHALL use Plus Jakarta Sans font family

#### Scenario: Icon display
- **WHEN** displaying origin input
- **THEN** the system SHALL display a "trip_origin" Material Symbol icon
- **WHEN** displaying destination input  
- **THEN** the system SHALL display a "location_on" Material Symbol icon
- **WHEN** displaying fuel consumption input
- **THEN** the system SHALL display a "local_gas_station" Material Symbol icon
- **WHEN** displaying fuel price input
- **THEN** the system SHALL display a "currency_lira" Material Symbol icon

#### Scenario: Route connector visual
- **WHEN** both origin and destination inputs are visible
- **THEN** the system SHALL display a vertical dotted line connecting the two inputs
- **AND** the line SHALL be positioned to the left of the input fields

### Requirement: Responsive Layout
The journey planner screen SHALL adapt to different mobile screen sizes while maintaining design integrity.

#### Scenario: Layout on standard mobile screen
- **WHEN** the screen is displayed on a device with width 360-428dp
- **THEN** all content SHALL be visible without horizontal scrolling
- **AND** the layout SHALL use the full screen width with appropriate padding
- **AND** the bottom action bar SHALL remain fixed at the bottom

#### Scenario: Keyboard handling
- **WHEN** the user focuses on any input field
- **THEN** the on-screen keyboard SHALL appear
- **AND** the screen SHALL scroll to ensure the focused input remains visible
- **AND** the calculate button SHALL remain accessible
