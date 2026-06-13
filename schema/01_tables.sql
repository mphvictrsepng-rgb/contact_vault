-- Sample data for contacts_db

INSERT INTO contacts (first_name, last_name, email, birth_date) VALUES
 ('Zanele', 'Dlamini', 'zanele@gmail.com', '1990-03-15'),
 ('Sipho', 'Nkosi', 'sipho@outlook.com', '1985-07-22'),
 ('Priya', 'Naidoo', 'priya@gmail.com', '1993-11-08'),
 ('Marcus', 'van der Berg', 'marcus@work.co.za', NULL);

INSERT INTO phone_numbers (contact_id, type, number) VALUES
 (1, 'mobile', '+27 82 555 0101'),
 (1, 'work', '+27 11 555 0200'),
 (2, 'mobile', '+27 73 555 0302'),
 (3, 'mobile', '+27 84 555 0403'),
 (3, 'home', '+27 90 552 0829'),
 (4, 'mobile', '+27 76 555 0504'),
 (4, 'work', '+27 21 555 0600');

INSERT INTO addresses (contact_id, label, street, city) VALUES
 (1, 'home', '12 Jacaranda St', 'Pretoria'),
 (1, 'home', '06 Van Velden St', 'Brits'),
 (2, 'work', '5 Long Street', 'Cape Town'),
 (3, 'home', '88 Grey Street', 'Durban');