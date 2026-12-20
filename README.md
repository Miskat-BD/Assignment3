# EventHive — Database Design & SQL Queries

**Programming Hero | Batch 8 | Assignment 3 (B8A3)**

## Overview

EventHive is an event management and ticket booking database designed using PostgreSQL. This project focuses on database design, table relationships, constraints, and SQL queries for managing events and ticket bookings.

The database contains three main tables: `users`, `events`, and `bookings`.

## Database Tables

- **users:** Stores user information, including name, email, password, and role (attendee or organizer).
- **events:** Stores event details such as title, category, date, location, available seats, price, and organizer information.
- **bookings:** Stores ticket booking information, including the number of tickets, total price, and booking status.

## Table Relationships

The database has three One-to-Many (1:N) relationships:

1. **Users → Events:** One organizer can organize multiple events.
2. **Users → Bookings:** One user can make multiple bookings.
3. **Events → Bookings:** One event can have multiple bookings.

The `bookings` table also represents the Many-to-Many (M:N) relationship between users and events.

## Key Database Rules

- Each user has a unique email address.
- User roles are either `attendee` or `organizer`.
- Both attendees and organizers can book tickets, but an organizer cannot book their own event.
- Each event has a positive seat capacity.
- Available seats cannot be negative or exceed total seats.
- Event prices cannot be negative.
- A booking must contain at least one ticket.
- Booking status can be `confirmed` or `cancelled`.
- Cancelled bookings remain in the booking history but are excluded from ticket sales and revenue reports.
- Booking totals preserve the ticket price at the time of booking.

## SQL Queries

This project includes four SQL reports:

1. **Booking History:** Retrieves all bookings, including cancelled bookings.
2. **Events with No Booking History:** Finds events that have never received any booking using `NOT EXISTS`.
3. **Available Tech Events:** Retrieves available tech events based on seat availability and a fixed date-time condition.
4. **Ticket Sales and Revenue:** Calculates confirmed bookings, tickets sold, and revenue for popular events using aggregation functions.

All four queries are available in [`queries.sql`](./queries.sql).

## ERD Diagram

[View EventHive ERD](https://drawsql.app/teams/miskat/diagrams/event-hive)

## Viva / Interview Video

[Watch Viva Video](https://drive.google.com/file/d/1j7jWjVGFHrewONBV1tOyAVrBNoyssF-m/view?usp=drive_link)

## Technologies Used

- PostgreSQL
- SQL
- DrawSQL (ERD Design)