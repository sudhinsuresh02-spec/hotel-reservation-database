# Hotel Reservation Database
I built this relational MySQL database for my B103 Database Management coursework to handle core hotel operations—guests, room types, rooms, bookings, and payments—in a clean third normal form (3NF) structure. My goal was to avoid data duplication and make everyday queries, such as checking arrivals or tracking payments, straightforward and reliable.

## Author
- Name: Sudhin Suresh
- Student ID: GH1060681
- Module: B103 Database Management
- Gisma University of Applied Sciences, Berlin

## Files
- `hotel_reservation_project.sql` – The main SQL script, including the table definitions (with primary keys, foreign keys, and constraints), sample data, 11 queries (including UPDATE and DELETE), and the `idx_booking_check_in` index.
- `er_diagram.png` – The ER diagram showing how the five tables connect through their primary and foreign keys.

## Tables
- `guest` – Keeps each guest's contact and profile details.
- `room_type` – Holds the room categories, standard nightly rates, and maximum guests.
- `room` – Lists individual rooms and links each one to a room type.
- `booking` – Acts as a junction table linking guests to rooms and storing check-in and check-out dates.
- `payment` – Tracks payments made against bookings, including amounts, dates, and payment methods.

## How to run
1. Open **DBeaver** (or MySQL Workbench) and connect to a MySQL server where the `hotel_reservation` schema does not already exist (the script creates it).
2. Open `hotel_reservation_project.sql` in a SQL editor.
3. Run the entire script rather than a single statement—in DBeaver, use **Execute SQL Script** (`⌥ Option + X`, or the play-with-lines icon) instead of `Cmd + Enter` so it creates the schema, tables, sample data, index, and runs the queries.

## Tools
- MySQL
- DBeaver
