#  Entity Relationship Diagram (ERD)

## Contact Vault Database Schema

This document describes the structure of the contacts_db database used in the Contact Vault project.

---

## Visual Diagram

```
┌─────────────────────────────────────┐
│            CONTACTS                 │
├─────────────────────────────────────┤
│ PK │ id                  (SERIAL)   │
│    │ first_name          (VARCHAR)  │
│    │ last_name           (VARCHAR)  │
│    │ birth_date          (DATE)     │
│    │ email               (VARCHAR)  │
│    │ notes               (TEXT)     │
│    │ created_at          (TIMESTAMPTZ)
└─────────────────────────────────────┘
            ▲           ▲
            │           │
        1:N │           │ 1:N
            │           │
            ▼           ▼
┌──────────────────────┐  ┌──────────────────────┐
│  PHONE_NUMBERS       │  │    ADDRESSES         │
├──────────────────────┤  ├──────────────────────┤
│PK│ id       (SERIAL) │  │PK│ id      (SERIAL) │
│FK│ contact_id (INT)  │  │FK│ contact_id (INT) │
│  │ type     (VARCHAR)│  │  │ label   (VARCHAR)│
│  │ number   (VARCHAR)│  │  │ street  (VARCHAR)│
│  │          │        │  │  │ city    (VARCHAR)│
│  │          │        │  │  │ country (VARCHAR)│
└──────────────────────┘  └──────────────────────┘

Legend:
PK = Primary Key (unique identifier)
FK = Foreign Key (links to another table)
1:N = One-to-Many relationship
```

---

## Table Definitions

### 1. **CONTACTS** Table
**Purpose:** Core person record

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| id | SERIAL | PRIMARY KEY | Unique identifier for each contact (auto-incrementing) |
| first_name | VARCHAR(100) | NOT NULL | Contact's first name (required) |
| last_name | VARCHAR(100) | NOT NULL | Contact's last name (required) |
| birth_date | DATE | NULLABLE | Contact's date of birth (optional) |
| email | VARCHAR(255) | UNIQUE | Contact's email address (must be unique if provided) |
| notes | TEXT | NULLABLE | Additional notes about the contact |
| created_at | TIMESTAMPTZ | DEFAULT NOW() | Timestamp when record was created |

**Sample Data (4 contacts):**
```
id | first_name | last_name    | birth_date | email                | created_at
---|------------|--------------|------------|----------------------|-------------------
1  | Zanele     | Dlamini      | 1990-03-15 | zanele@gmail.com     | 2026-06-13 17:15:51
2  | Sipho      | Nkosi        | 1985-07-22 | sipho@outlook.com    | 2026-06-13 17:15:51
3  | Priya      | Naidoo       | 1993-11-08 | priya@gmail.com      | 2026-06-13 17:15:51
4  | Marcus     | van der Berg | NULL       | marcus@work.co.za    | 2026-06-13 17:15:51
```

---

### 2. **PHONE_NUMBERS** Table
**Purpose:** Multiple phone numbers per contact

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| id | SERIAL | PRIMARY KEY | Unique identifier for each phone number |
| contact_id | INTEGER | FK to CONTACTS(id), ON DELETE CASCADE | Links to the person this phone belongs to |
| type | VARCHAR(20) | NOT NULL, CHECK (type IN ('mobile','home','work','other')) | Type of phone number (restricted to 4 valid options) |
| number | VARCHAR(30) | NOT NULL | The actual phone number |

**Foreign Key Relationship:**
- `contact_id` references `contacts.id`
- `ON DELETE CASCADE` means if a contact is deleted, all their phone numbers are deleted too

**Sample Data (7 phone numbers):**
```
id | contact_id | type   | number
---|------------|--------|---------------------
1  | 1          | mobile | +27 82 555 0101
2  | 1          | work   | +27 11 555 0200
3  | 2          | mobile | +27 73 555 0302
4  | 3          | mobile | +27 84 555 0403
5  | 3          | home   | +27 90 552 0829
6  | 4          | mobile | +27 76 555 0504
7  | 4          | work   | +27 21 555 0600
```

**Phone Number Distribution:**
- Zanele (id=1): 2 phone numbers (mobile, work)
- Sipho (id=2): 1 phone number (mobile)
- Priya (id=3): 2 phone numbers (mobile, home)
- Marcus (id=4): 2 phone numbers (mobile, work)

---

### 3. **ADDRESSES** Table
**Purpose:** Multiple addresses per contact

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| id | SERIAL | PRIMARY KEY | Unique identifier for each address |
| contact_id | INTEGER | FK to CONTACTS(id), ON DELETE CASCADE | Links to the person this address belongs to |
| label | VARCHAR(50) | DEFAULT 'home' | Type of address (home, work, etc.) |
| street | VARCHAR(200) | NULLABLE | Street address |
| city | VARCHAR(100) | NULLABLE | City name |
| country | VARCHAR(100) | DEFAULT 'South Africa' | Country (defaults to South Africa) |

**Foreign Key Relationship:**
- `contact_id` references `contacts.id`
- `ON DELETE CASCADE` means if a contact is deleted, all their addresses are deleted too

**Sample Data (4 addresses):**
```
id | contact_id | label | street           | city        | country
---|------------|-------|------------------|-------------|---------------
1  | 1          | home  | 12 Jacaranda St  | Pretoria    | South Africa
2  | 1          | home  | 06 Van Velden St | Brits       | South Africa
3  | 2          | work  | 5 Long Street    | Cape Town   | South Africa
4  | 3          | home  | 88 Grey Street   | Durban      | South Africa
```

**Address Distribution:**
- Zanele (id=1): 2 addresses (Pretoria home, Brits home)
- Sipho (id=2): 1 address (Cape Town work)
- Priya (id=3): 1 address (Durban home)
- Marcus (id=4): 0 addresses

---

## Relationships

### One-to-Many: CONTACTS → PHONE_NUMBERS
- **One contact can have many phone numbers**
- **One phone number belongs to one contact**
- If a contact is deleted, all their phone numbers are automatically deleted (CASCADE)
- **Current data:** 4 contacts have 7 phone numbers total

### One-to-Many: CONTACTS → ADDRESSES
- **One contact can have many addresses**
- **One address belongs to one contact**
- If a contact is deleted, all their addresses are automatically deleted (CASCADE)
- **Current data:** 4 contacts have 4 addresses total

---

## Data Integrity Rules

1. **Primary Keys:** Every table has a unique `id` that identifies each row
2. **Foreign Keys:** `contact_id` in phone_numbers and addresses must exist in contacts table
3. **Constraints:**
   - Contact first_name and last_name are required (NOT NULL)
   - Email must be unique if provided
   - Phone type must be one of: mobile, home, work, other
   - Addresses default to South Africa if country not specified
4. **Cascading Deletes:** Deleting a contact automatically deletes all their phone numbers and addresses

---

## Normalization

This schema follows **Third Normal Form (3NF)**:

 **No redundant data** — Contact info is stored once in contacts table  
 **Proper relationships** — Phone numbers and addresses are linked via foreign keys  
 **Atomic values** — Each field contains a single, indivisible value  
 **No transitive dependencies** — All non-key fields depend on the primary key

---

## Query Examples Using This Schema

### Find all contacts with their phone numbers
```sql
SELECT c.first_name, c.last_name, p.type, p.number
FROM contacts c
JOIN phone_numbers p ON c.id = p.contact_id
ORDER BY c.last_name;
```

**Output:**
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

**Output:**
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

**Output:**
```
 first_name | last_name | address_count
------------+-----------+---------------
 Zanele     | Dlamini   |             2
```

### Get a complete contact profile
```sql
SELECT 
    c.id,
    c.first_name || ' ' || c.last_name AS full_name,
    c.email,
    c.birth_date,
    STRING_AGG(p.number, ', ') AS phone_numbers,
    STRING_AGG(a.street || ', ' || a.city, '; ') AS addresses
FROM contacts c
LEFT JOIN phone_numbers p ON c.id = p.contact_id
LEFT JOIN addresses a ON c.id = a.contact_id
GROUP BY c.id, c.first_name, c.last_name, c.email, c.birth_date;
``` 
---