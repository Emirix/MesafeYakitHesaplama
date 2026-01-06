## ADDED Requirements

### Requirement: Journey Results Display
The application SHALL provide a journey results screen that displays the calculated trip cost and all relevant trip details after a successful calculation.

#### Scenario: Screen header display
- **WHEN** the journey results screen is opened
- **THEN** the screen displays a header with title "Yolculuk Sonuçları"
- **AND** displays a back button to return to the journey planner
- **AND** displays a share button in the top-right corner

#### Scenario: Route summary display
- **WHEN** the results screen is displayed
- **THEN** the system SHALL show the origin city name
- **AND** SHALL show an arrow icon pointing to the destination
- **AND** SHALL show the destination city name
- **AND** SHALL show the current date and departure time below the route

#### Scenario: Route visualization
- **WHEN** the results are displayed
- **THEN** the system SHALL display a visual route card with a map background image
- **AND** SHALL overlay the total distance in kilometers on the card
- **AND** SHALL overlay the estimated travel time in hours and minutes on the card
- **AND** SHALL display a car icon to indicate vehicle travel

#### Scenario: Cost display
- **WHEN** the calculated cost is shown
- **THEN** the system SHALL display the total fuel cost prominently in large text
- **AND** SHALL format the cost in Turkish Lira with ₺ symbol
- **AND** SHALL display the amount with two decimal places (e.g., "850,00")
- **AND** SHALL include the label "Tahmini Yakıt Maliyeti" above the cost
- **AND** SHALL include a decorative background glow effect behind the cost

#### Scenario: Economical route badge
- **WHEN** the calculated route is displayed
- **THEN** the system SHALL display a "Tasarruflu Rota" badge with green styling
- **AND** SHALL include a trending down icon in the badge

#### Scenario: Calculation details breakdown
- **WHEN** the results screen is displayed
- **THEN** the system SHALL show a "Hesaplama Detayları" section
- **AND** SHALL display the fuel consumption rate (L/100km)
- **AND** SHALL display the unit fuel price (₺/lt)
- **AND** SHALL display the fuel type (e.g., "Benzin")
- **AND** SHALL display the route type (e.g., "En Kısa")
- **AND** each detail line SHALL include an appropriate icon

#### Scenario: Action buttons
- **WHEN** the user views the results
- **THEN** the system SHALL display a "Paylaş" (Share) button
- **AND** SHALL display a "Yeni Hesaplama" (New Calculation) button
- **AND** the new calculation button SHALL be more visually prominent with primary color styling

#### Scenario: New calculation action
- **WHEN** the user taps the "Yeni Hesaplama" button
- **THEN** the system SHALL navigate back to the journey planner screen
- **AND** SHALL reset all input fields to empty state

#### Scenario: Back navigation
- **WHEN** the user taps the back button in the header
- **THEN** the system SHALL navigate back to the journey planner screen
- **AND** SHALL preserve the previously entered values

### Requirement: Visual Design Consistency
The journey results UI SHALL match the provided design specifications for colors, typography, spacing, and effects.

#### Scenario: Dark theme styling
- **WHEN** the results screen is displayed
- **THEN** the background color SHALL be #111621 (background-dark)
- **AND** card surfaces SHALL be #1c212c (surface-dark)
- **AND** the primary accent color SHALL be #195de6 (primary blue)
- **AND** text SHALL use Plus Jakarta Sans font family
- **AND** secondary text SHALL use Noto Sans font family

#### Scenario: Cost presentation styling
- **WHEN** displaying the total cost
- **THEN** the cost amount SHALL be displayed in extra-large bold typography
- **AND** SHALL use the primary blue color (#195de6)
- **AND** SHALL include a subtle glow effect in the background
- **AND** the card SHALL have rounded corners and subtle shadow

#### Scenario: Detail list styling
- **WHEN** displaying the calculation details list
- **THEN** each row SHALL have a light divider between items
- **AND** each row SHALL display an icon on the left side
- **AND** each row SHALL display the label in the middle
- **AND** each row SHALL display the value on the right side
- **AND** SHALL use consistent padding and spacing throughout

### Requirement: Data Accuracy Display
The journey results screen SHALL accurately display all calculated values and input parameters.

#### Scenario: Distance display accuracy
- **WHEN** showing the distance between cities
- **THEN** the distance SHALL match the value from the city distance data
- **AND** SHALL be displayed in kilometers with no decimal places

#### Scenario: Cost calculation display
- **WHEN** displaying the total cost
- **THEN** the cost SHALL be calculated as: (distance / 100) × fuelConsumption × fuelPrice
- **AND** SHALL be rounded to two decimal places
- **AND** SHALL use Turkish number formatting with comma as decimal separator

#### Scenario: Time estimation display  
- **WHEN** showing estimated travel time
- **THEN** the time SHALL be calculated assuming 100 km/h average speed
- **AND** SHALL be displayed in hours and minutes format (e.g., "4 sa 30 dk")
