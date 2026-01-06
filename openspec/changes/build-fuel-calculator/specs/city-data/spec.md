## ADDED Requirements

### Requirement: Turkish Province Data
The system SHALL provide access to a complete list of all 81 Turkish provinces for city selection.

#### Scenario: Province list availability
- **WHEN** the application needs to display city options
- **THEN** the system SHALL provide a list of all 81 Turkish provinces
- **AND** each province SHALL have a unique province code (e.g., "34" for Istanbul)
- **AND** each province SHALL have a display name in Turkish (e.g., "İstanbul")

#### Scenario: Province retrieval
- **WHEN** requesting the list of provinces
- **THEN** the system SHALL return all provinces in alphabetical order by name
- **AND** SHALL include major cities such as İstanbul, Ankara, İzmir, Antalya, Bursa

#### Scenario: Province code lookup
- **WHEN** looking up a province by its code
- **AND** the code exists in the dataset
- **THEN** the system SHALL return the corresponding province name
- **WHEN** the code does not exist
- **THEN** the system SHALL return null or indicate province not found

#### Scenario: Province name search
- **WHEN** searching for a province by name
- **AND** the name matches exactly (case-insensitive)
- **THEN** the system SHALL return the corresponding province code and data
- **WHEN** the name does not match any province
- **THEN** the system SHALL return null or empty result

### Requirement: Distance Data Matrix
The system SHALL provide accurate distance data between all Turkish provinces for trip cost calculation.

#### Scenario: Distance lookup between two provinces
- **WHEN** requesting distance from province A to province B
- **THEN** the system SHALL return the distance in kilometers
- **AND** the distance SHALL be a positive number or zero
- **AND** SHALL use road distance (not as-the-crow-flies distance)

#### Scenario: Bidirectional distance consistency
- **WHEN** requesting distance from İstanbul to Ankara
- **AND** requesting distance from Ankara to İstanbul
- **THEN** both requests SHALL return the same distance value

#### Scenario: Same city distance
- **WHEN** requesting distance from a city to itself
- **THEN** the system SHALL return 0 km

#### Scenario: Distance data coverage
- **WHEN** querying distance between any two different provinces
- **THEN** the system SHALL have distance data available
- **AND** SHALL not return null or undefined
- **AND** the distance SHALL be a reasonable value between 0 and 2000 km

#### Scenario: Sample distance verification
- **WHEN** querying distance from İstanbul to Ankara
- **THEN** the system SHALL return approximately 450 km (±10%)
- **WHEN** querying distance from İstanbul to İzmir
- **THEN** the system SHALL return approximately 340 km (±10%)
- **WHEN** querying distance from Ankara to Antalya
- **THEN** the system SHALL return approximately 480 km (±10%)

### Requirement: Data Storage and Access
The city and distance data SHALL be stored efficiently and accessed quickly without network dependency.

#### Scenario: Offline data access
- **WHEN** the application is running without internet connection
- **AND** requesting province or distance data
- **THEN** the system SHALL return the data without errors
- **AND** SHALL not require any network calls

#### Scenario: Data initialization
- **WHEN** the application starts for the first time
- **THEN** all province data SHALL be immediately available
- **AND** all distance data SHALL be immediately available
- **AND** data loading SHALL complete in less than 500 milliseconds

#### Scenario: Memory efficiency
- **WHEN** storing distance data for all province pairs
- **THEN** the total data size SHALL be less than 500 KB
- **AND** SHALL use an efficient data structure (map/dictionary) for O(1) lookups

### Requirement: Data Accuracy and Source
The distance data SHALL be sourced from reliable mapping services and periodically validated.

#### Scenario: Data source documentation
- **WHEN** reviewing the data implementation
- **THEN** the code or documentation SHALL indicate the source of distance data
- **AND** SHALL include the date when data was last updated
- **AND** SHALL provide instructions for updating distance data

#### Scenario: Major highway routes
- **WHEN** calculating distances between major cities
- **THEN** the distances SHALL reflect primary highway routes (e.g., O-3, O-4, D-100)
- **AND** SHALL not use local roads unless no highway alternative exists

#### Scenario: Distance reasonableness validation
- **WHEN** any distance value is added or updated
- **THEN** the distance SHALL be verified to be greater than straight-line distance
- **AND** SHALL be less than 2× the straight-line distance
- **AND** SHALL not exceed 2000 km (maximum distance in Turkey)

### Requirement: Data Model Structure
The data SHALL follow a consistent structure for easy maintenance and extension.

#### Scenario: Province model consistency
- **WHEN** representing a province in code
- **THEN** the model SHALL include a string code field
- **AND** SHALL include a string name field
- **AND** SHALL be immutable once created
- **AND** SHALL support equality comparison

#### Scenario: Distance key format
- **WHEN** storing distances in the data structure
- **THEN** keys SHALL use a consistent format (e.g., "code1-code2")
- **AND** SHALL be case-insensitive or normalized to lowercase
- **AND** SHALL support bidirectional lookup without duplication
