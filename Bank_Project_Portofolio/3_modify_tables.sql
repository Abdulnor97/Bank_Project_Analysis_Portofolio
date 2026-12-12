/* ⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️
Database Load Issues (follow if receiving permission denied when running SQL code below)

Possible Errors:
- ERROR >>  duplicate key value violates unique constraint "accounts_pkey"
- ERROR >> could not open file "C:\Users\...\accounts.csv" for reading: Permission denied

1. Drop the Database (run it while connected to another database, e.g. postgres)
            DROP DATABASE IF EXISTS bank;
2. Repeat steps to create database and load table schemas
            - 1_create_database.sql
            - 2_create_tables.sql
3. Open pgAdmin
4. In Object Explorer (left-hand pane), navigate to `bank` database
5. Right-click `bank` and select `PSQL Tool`
            - This opens a terminal window to write the following code
6. Get the absolute file path of your csv files
            1. Find path by right-clicking a CSV file in VS Code and selecting “Copy Path”
7. Paste the following into `PSQL Tool`, (with the CORRECT file path)

\copy accounts FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\accounts.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy branches FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\branches.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy customers FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\customers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy loans FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\loans.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy transactions FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\transactions_1.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy transactions FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\transactions_2.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy transactions FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\transactions_3.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy transactions FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\transactions_4.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

8. Then run only the foreign keys and indexes at the bottom of this file
⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️ */

-- Load data (skip this part if you used PSQL Tool)
COPY accounts FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\accounts.csv' CSV HEADER;
COPY branches FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\branches.csv' CSV HEADER;
COPY customers FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\customers.csv' CSV HEADER;
COPY loans FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\loans.csv' CSV HEADER;
COPY transactions FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\transactions_1.csv' CSV HEADER;
COPY transactions FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\transactions_2.csv' CSV HEADER;
COPY transactions FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\transactions_3.csv' CSV HEADER;
COPY transactions FROM 'C:\Users\NB\Documents\Bank_Project\bank_part1\data\transactions_4.csv' CSV HEADER;

-- Foreign keys (run after the data is loaded)
ALTER TABLE accounts ADD FOREIGN KEY (customer_id) REFERENCES customers (customer_id);
ALTER TABLE accounts ADD FOREIGN KEY (branch_id) REFERENCES branches (branch_id);
ALTER TABLE loans ADD FOREIGN KEY (customer_id) REFERENCES customers (customer_id);
ALTER TABLE transactions ADD FOREIGN KEY (account_id) REFERENCES accounts (account_id);

-- Indexes for better performance
CREATE INDEX idx_accounts_customer_id ON accounts (customer_id);
CREATE INDEX idx_accounts_branch_id ON accounts (branch_id);
CREATE INDEX idx_loans_customer_id ON loans (customer_id);
CREATE INDEX idx_transactions_account_id ON transactions (account_id);