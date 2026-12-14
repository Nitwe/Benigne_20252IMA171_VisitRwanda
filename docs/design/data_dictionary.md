# VisitRwanda – Data Dictionary

## 1. HOTEL

| Column | Description | Key | Required |
|---|---|---|---|
| hotel_id | Unique hotel identifier | PK | Yes |
| hotel_name | Name/category of hotel | | Yes |

## 2. COUNTRY

| Column | Description | Key | Required |
|---|---|---|---|
| country_id | Unique country identifier | PK | Yes |
| country_code | Guest country code | Unique | Yes |

## 3. ROOM_TYPE

| Column | Description | Key | Required |
|---|---|---|---|
| room_type_id | Unique room type identifier | PK | Yes |
| room_type_code | Room category code | Unique | Yes |

## 4. MEAL_PLAN

| Column | Description | Key | Required |
|---|---|---|---|
| meal_plan_id | Unique meal plan identifier | PK | Yes |
| meal_code | Meal plan category code | Unique | Yes |

## 5. BOOKING

| Column | Description | Key | Required |
|---|---|---|---|
| booking_id | Unique booking identifier | PK | Yes |
| hotel_id | Associated hotel | FK | Yes |
| country_id | Guest country | FK | No |
| reserved_room_type_id | Reserved room category | FK | Yes |
| assigned_room_type_id | Assigned room category | FK | Yes |
| meal_plan_id | Selected meal plan | FK | Yes |
| is_canceled | Indicates cancellation | | Yes |
| lead_time | Days between booking and arrival | | Yes |
| arrival_date_year | Arrival year | | Yes |
| arrival_date_month | Arrival month | | Yes |
| arrival_date_week_number | Arrival week number | | Yes |
| arrival_date_day_of_month | Arrival day | | Yes |
| stays_in_weekend_nights | Weekend nights stayed | | Yes |
| stays_in_week_nights | Weekday nights stayed | | Yes |
| adults | Number of adults | | Yes |
| children | Number of children | | No |
| babies | Number of babies | | Yes |
| market_segment | Booking market segment | | Yes |
| distribution_channel | Booking distribution channel | | Yes |
| is_repeated_guest | Indicates returning guest | | Yes |
| previous_cancellations | Previous cancellations | | Yes |
| previous_bookings_not_canceled | Previous successful bookings | | Yes |
| booking_changes | Number of booking changes | | Yes |
| deposit_type | Deposit category | | Yes |
| agent | Travel agent identifier | | No |
| company | Company identifier | | No |
| days_in_waiting_list | Days awaiting confirmation | | Yes |
| customer_type | Customer category | | Yes |
| adr | Average daily rate | | Yes |
| required_car_parking_spaces | Parking spaces requested | | Yes |
| total_of_special_requests | Number of special requests | | Yes |
| reservation_status | Final reservation status | | Yes |
| reservation_status_date | Date of reservation status | | Yes |

## 6. Relationship Summary

- HOTEL (1) → BOOKING (Many)
- COUNTRY (1) → BOOKING (Many)
- ROOM_TYPE (1) → BOOKING (Many), through reserved_room_type_id and assigned_room_type_id.
- MEAL_PLAN (1) → BOOKING (Many)

## 7. Key Definitions

- PK: Primary Key – uniquely identifies each record.
- FK: Foreign Key – connects related tables.
- Unique: Prevents duplicate values.
- Required: Value must be provided.
- Optional: Value may be missing.
