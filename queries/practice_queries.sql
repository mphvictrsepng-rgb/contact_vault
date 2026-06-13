--here I'm practicing queries for the contacts_db

--query 1: a full contact list, sorted by last name
SELECT first_name, last_name, email
FROM contacts
ORDER BY last_name, first_name;

--query 2: all the phone numbers for a specific contact
SELECT c.first_name, c.last_name, p.type, p.number
FROM contacts c
JOIN phone_numbers p ON c.id = p.contact_id
WHERE c.last_name = 'Dlamini';

-- Query 3: contacts with birth days this month
SELECT first_name, last_name, birth_date
FROM contacts
WHERE EXTRACT(MONTH FROM birth_date) = EXTRACT(MONTH FROM CURRENT_DATE)
ORDER BY EXTRACT(DAY FROM birth_date);

-- Query 4: Contacts with more than one phone number
SELECT c.first_name, c.last_name, COUNT(p.id) AS phone_count
FROM contacts c
JOIN phone_numbers p ON c.id = p.contact_id
GROUP BY c.id, c.first_name, c.last_name
HAVING COUNT(p.id) > 1;

-- Query 5: Search by name (case-insensitive)
SELECT first_name, last_name, email
FROM contacts
WHERE first_name ILIKE '%zi%' OR last_name ILIKE '%zi%';