# Phase II – Data Sourcing, Normalization and Logical Design

## 1. Introduction

The VisitRwanda project uses the Hotel Booking Demand dataset as sample data for database design and testing.

The dataset contains hotel booking records from Portugal. It is not actual Rwanda tourism data. It provides sample booking information that helps demonstrate how a tourism booking database can be organized.

## 2. Identified Entities

The database contains five related entities.

### 2.1 HOTEL
Stores the hotel category or property associated with a booking.

- hotel_id (PK)
- hotel_name

### 2.2 COUNTRY
Stores the country codes associated with guests.

- country_id (PK)
- country_code (Unique)

### 2.3 ROOM_TYPE
Stores room categories.

- room_type_id (PK)
- room_type_code (Unique)

### 2.4 MEAL_PLAN
Stores meal plan categories.

- meal_plan_id (PK)
- meal_code (Unique)

### 2.5 BOOKING
Stores individual booking information.

- booking_id (PK)
- hotel_id (FK)
- country_id (FK, optional)
- reserved_room_type_id (FK)
- assigned_room_type_id (FK)
- meal_plan_id (FK)
- is_canceled
- lead_time
- arrival_date_year
- arrival_date_month
- arrival_date_week_number
- arrival_date_day_of_month
- stays_in_weekend_nights
- stays_in_week_nights
- adults
- children
- babies
- market_segment
- distribution_channel
- is_repeated_guest
- previous_cancellations
- previous_bookings_not_canceled
- booking_changes
- deposit_type
- agent
- company
- days_in_waiting_list
- customer_type
- adr
- required_car_parking_spaces
- total_of_special_requests
- reservation_status
- reservation_status_date

A generated booking_id will uniquely identify each booking record.

## 3. Relationships

- One HOTEL can have many BOOKINGS.
- One COUNTRY can be associated with many BOOKINGS.
- One ROOM_TYPE can be referenced by many BOOKINGS as a reserved or assigned room type.
- One MEAL_PLAN can be associated with many BOOKINGS.

Each booking references one hotel, one meal plan, and its room categories. Country information may be missing in the original dataset.

## 4. Normalization Process

### 4.1 Unnormalized Form (UNF)

The original dataset contains booking information in a single table. It combines hotel details, guest country codes, room categories, meal plans, and reservation information.

This creates unnecessary repetition because the same hotel, country, room type, and meal plan values may appear in many records.

### 4.2 First Normal Form (1NF)

The data is organized so that:
- Each column contains one value.
- Each record represents one booking.
- Each booking can be uniquely identified using booking_id.
- There are no repeating groups within a record.

### 4.3 Second Normal Form (2NF)

The BOOKING table uses a single-column primary key, booking_id.

Therefore, every non-key attribute depends on the whole primary key. Partial dependencies are avoided.

### 4.4 Third Normal Form (3NF)

Repeated descriptive values are separated into lookup tables:
- Hotel information is stored in HOTEL.
- Country codes are stored in COUNTRY.
- Room categories are stored in ROOM_TYPE.
- Meal categories are stored in MEAL_PLAN.

The BOOKING table stores foreign keys referencing these tables.

This reduces repeated values and removes transitive dependencies from the booking records.

## 5. Primary and Foreign Keys

| Table | Primary Key | Foreign Keys |
|---|---|---|
| HOTEL | hotel_id | None |
| COUNTRY | country_id | None |
| ROOM_TYPE | room_type_id | None |
| MEAL_PLAN | meal_plan_id | None |
| BOOKING | booking_id | hotel_id, country_id, reserved_room_type_id, assigned_room_type_id, meal_plan_id |

## 6. Field Mapping

| Original Dataset Field | Target Table | Target Column |
|---|---|---|
| hotel | HOTEL | hotel_name |
| country | COUNTRY | country_code |
| reserved_room_type | ROOM_TYPE | room_type_code |
| assigned_room_type | ROOM_TYPE | room_type_code |
| meal | MEAL_PLAN | meal_code |
| Other booking fields | BOOKING | Corresponding booking columns |

The original hotel, country, room and meal values will be replaced by their corresponding generated IDs when loading the normalized tables.

## 7. Data Limitations

- The dataset represents hotels in Portugal.
- It does not contain actual Rwanda national park booking records.
- Some fields may contain missing values.
- The dataset will be used as sample data for database design and testing.

## 8. Conclusion

The proposed five-table design organizes booking information into related entities. It reduces unnecessary repetition, establishes primary and foreign keys, and provides a structured foundation for implementing the VisitRwanda database.

## Data Quality Checks

| Check | Result |
|---|---:|
| Total Records | 119,390 |
| Missing Country Values | 488 |
| Missing Children Values | 0 |
| Missing Agent Values | 16,340 |
| Missing Company Values | 112,593 |
| Duplicate Records | Not checked |

The dataset contains missing values in several columns. These will be considered during the database design and data-cleaning process.
