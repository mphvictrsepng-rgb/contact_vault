#  Contact Vault

## Project Overview

A normalised PostgreSQL database for managing personal contacts, phone numbers, and addresses.

### Skills Demonstrated
- Normalised schema design with multiple related tables
- Correct data types and constraints (VARCHAR, DATE, SERIAL, PRIMARY KEY, FOREIGN KEY)
- CRUD operations (INSERT, SELECT, UPDATE, DELETE)
- JOINs and aggregate queries
- Date functions and pattern matching

## Database Schema

| Table | Purpose | Rows (sample) |
|-------|---------|---------------|
| **contacts** | Core person record (name, email, birthday) | 4 |
| **phone_numbers** | Multiple phone numbers per contact | 7 |
| **addresses** | Multiple addresses per contact | 4 |


## Tech Stack

- **Database:** PostgreSQL 14+
- **Tools:** pgAdmin 4 or psql
- **Version Control:** Git + GitHub

##  Quick Start

### Prerequisites
- PostgreSQL installed on your machine
- psql or pgAdmin available

### Setup Instructions

```bash
# 1. Clone this repository
git clone https://github.com/mphvictrsepng-rgb/contact-vault.git
cd contact-vault

# 2. Create the database
createdb contacts_db

# 3. Create tables (run schema file)
psql -d contacts_db -f schema/01_tables.sql

# 4. Insert sample data (run seed file)
psql -d contacts_db -f seed/seed.sql

# 5. Run example queries
psql -d contacts_db -f queries/practice_queries.sql
```

## Example Queries

### Find all contacts with their phone numbers
```sql
SELECT c.first_name, c.last_name, p.type, p.number
FROM contacts c
JOIN phone_numbers p ON c.id = p.contact_id
ORDER BY c.last_name;
```

**Sample Output:**
```
 first_name | last_name    | type   | number
------------+--------------+--------+---------------------
 Marcus     | van der Berg | mobile | +27 76 555 0504
 Marcus     | van der Berg | work   | +27 21 555 0600
 Priya      | Naidoo       | mobile | +27 84 555 0403
 Priya      | Naidoo       | home   | +27 90 552 0829
 Sipho      | Nkosi        | mobile | +27 73 555 0302
 Zanele     | Dlamini      | mobile | +27 82 555 0101
 Zanele     | Dlamini      | work   | +27 11 555 0200
```

### Find contacts with multiple phone numbers
```sql
SELECT c.first_name, c.last_name, COUNT(p.id) AS phone_count
FROM contacts c
JOIN phone_numbers p ON c.id = p.contact_id
GROUP BY c.id, c.first_name, c.last_name
HAVING COUNT(p.id) > 1;
```

**Sample Output:**
```
 first_name | last_name    | phone_count
------------+--------------+------------
 Zanele     | Dlamini      |           2
 Priya      | Naidoo       |           2
 Marcus     | van der Berg |           2
```

### Find contacts with multiple addresses
```sql
SELECT c.first_name, c.last_name, COUNT(a.id) AS address_count
FROM contacts c
LEFT JOIN addresses a ON c.id = a.contact_id
GROUP BY c.id, c.first_name, c.last_name
HAVING COUNT(a.id) > 1;
```

**Sample Output:**
```
 first_name | last_name | address_count
------------+-----------+---------------
 Zanele     | Dlamini   |             2
```

## Project Structure

```
contact-vault/
├── README.md                    
├── .gitignore                   
├── .env.example                 ← Template for environment variables
│
├── schema/
│   └── 01_tables.sql            ← CREATE TABLE statements (3 tables)
│
├── seed/
│   └── seed.sql                 ← INSERT sample data (4 contacts, 7 phones, 4 addresses)
│
├── queries/
│   └── practice_queries.sql     ← 5 practice SQL queries
│
├── docs/
│   └── ERD.md                   ← Entity Relationship Diagram (database schema)
│
└── ...
```

## Links

- **GitHub Repository:** https://github.com/mphvictrsepng-rgb/contact-vault
- **LinkedIn:** https://www.linkedin.com/in/mpho-sepeng-859084210/
