#  Contacts Database

A normalised PostgreSQL database for managing personal contacts, phone numbers, and addresses.

##  Project Overview

This is **Project 1 (Beginner)** from the PostgreSQL Project Workbook. It covers:
- Normalised schema design with multiple related tables
- Correct data types and constraints
- CRUD operations (INSERT, SELECT, UPDATE, DELETE)
- Joins and aggregate queries

##  Schema

| Table | Purpose |
|-------|---------|
| **contacts** | Core person record |
| **phone_numbers** | Multiple phone numbers per contact |
| **addresses** | Multiple addresses per contact |

##  Tech Stack

- PostgreSQL 14+
- pgAdmin 4 or psql

##  Quick Start

### Prerequisites
- PostgreSQL installed
- psql or pgAdmin available

### Setup
```bash
# 1. Clone the repo
git clone https://github.com/mphvictrsepng-rgb/contacts-db.git
cd contacts-db

# 2. Create the database
createdb contacts_db

# 3. Apply schema
psql -d contacts_db -f schema/01_tables.sql

# 4. Seed with sample data
psql -d contacts_db -f seed/seed.sql
```

##  Example Query

```sql
-- Find all contacts with their phone numbers
SELECT c.first_name, c.last_name, p.type, p.number
FROM contacts c
JOIN phone_numbers p ON c.id = p.contact_id
ORDER BY c.last_name;
```

##  Folder Structure