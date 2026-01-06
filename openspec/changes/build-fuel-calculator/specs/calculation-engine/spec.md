## ADDED Requirements

### Requirement: Fuel Cost Calculation
The system SHALL provide accurate fuel cost calculation based on distance, fuel consumption rate, and fuel price.

#### Scenario: Basic cost calculation
- **WHEN** calculating the fuel cost for a trip
- **AND** distance is 450 km
- **AND** fuel consumption is 7.0 L/100km
- **AND** fuel price is 40.50 ₺/liter
- **THEN** the system SHALL calculate liters needed as (450 / 100) × 7.0 = 31.5 liters
- **AND** SHALL calculate total cost as 31.5 × 40.50 = 1,275.75 ₺

#### Scenario: Zero distance handling
- **WHEN** calculating cost for same origin and destination
- **AND** distance is 0 km
- **THEN** the system SHALL return a total cost of 0.00 ₺
- **AND** SHALL return fuel needed as 0.0 liters

#### Scenario: Decimal precision
- **WHEN** calculating fuel cost
- **THEN** the result SHALL be rounded to 2 decimal places
- **AND** SHALL use standard rounding rules (round half up)

#### Scenario: Large distance calculation
- **WHEN** calculating cost for distance over 1000 km
- **AND** distance is 1250 km
- **AND** fuel consumption is 8.5 L/100km  
- **AND** fuel price is 43.20 ₺/liter
- **THEN** the system SHALL calculate correctly without overflow errors
- **AND** SHALL return 4,590.00 ₺

#### Scenario: Calculation formula verification
- **WHEN** performing any fuel cost calculation
- **THEN** the system SHALL use the formula: totalCost = (distance ÷ 100) × fuelConsumption × fuelPrice
- **AND** all intermediate calculations SHALL use double precision floating point

### Requirement: Travel Time Estimation
The system SHALL provide estimated travel time based on distance and average speed assumptions.

#### Scenario: Time calculation
- **WHEN** estimating travel time
- **AND** distance is 450 km
- **THEN** the system SHALL assume an average speed of 100 km/h
- **AND** SHALL calculate time as 450 / 100 = 4.5 hours
- **AND** SHALL format as "4 sa 30 dk" (hours and minutes)

#### Scenario: Time formatting for whole hours
- **WHEN** travel time is exactly whole hours
- **AND** calculated time is 3.0 hours
- **THEN** the system SHALL format as "3 sa 0 dk"

#### Scenario: Time formatting for partial hours
- **WHEN** travel time includes minutes
- **AND** calculated time is 2.75 hours (165 minutes)
- **THEN** the system SHALL format as "2 sa 45 dk"

### Requirement: Input Validation
The calculation engine SHALL validate all input parameters before performing calculations.

#### Scenario: Negative distance rejection
- **WHEN** attempting calculation with negative distance
- **THEN** the system SHALL reject the input
- **AND** SHALL not perform the calculation

#### Scenario: Negative fuel consumption rejection
- **WHEN** fuel consumption is less than or equal to 0
- **THEN** the system SHALL reject the input
- **AND** SHALL return an error indicating invalid fuel consumption

#### Scenario: Negative fuel price rejection
- **WHEN** fuel price is less than or equal to 0
- **THEN** the system SHALL reject the input
- **AND** SHALL return an error indicating invalid fuel price

#### Scenario: Valid input range
- **WHEN** all inputs are positive numbers
- **AND** fuel consumption is between 1.0 and 50.0 L/100km
- **AND** fuel price is between 1.0 and 200.0 ₺/liter
- **AND** distance is between 0 and 10000 km
- **THEN** the system SHALL accept the inputs
- **AND** SHALL perform the calculation

### Requirement: Calculation Output Format
The system SHALL provide calculation results in a structured format suitable for display.

#### Scenario: Result object structure
- **WHEN** calculation is complete
- **THEN** the result SHALL include total cost in Turkish Lira
- **AND** SHALL include total fuel needed in liters
- **AND** SHALL include estimated travel time in hours
- **AND** SHALL include the original input parameters for reference

#### Scenario: Turkish number formatting
- **WHEN** formatting numbers for display
- **THEN** the system SHALL use comma (,) as decimal separator
- **AND** SHALL use period (.) as thousands separator for large numbers
- **AND** SHALL display exactly 2 decimal places for currency values

#### Scenario: Unit display
- **WHEN** presenting fuel consumption
- **THEN** the value SHALL be suffixed with "lt/100km"
- **WHEN** presenting fuel price
- **THEN** the value SHALL be suffixed with "₺/lt"
- **WHEN** presenting total cost
- **THEN** the value SHALL be prefixed with "₺" symbol
