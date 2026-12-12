-- Drop old tables so the script can be run again (this deletes their data)
DROP TABLE IF EXISTS transactions, loans, accounts, customers, branches;

-- Create accounts table with primary key
CREATE TABLE public.accounts
(
    account_id INT PRIMARY KEY,
    customer_id INT,
    branch_id INT,
    account_type TEXT,
    open_date DATE,
    status TEXT
);

-- Create branches table with primary key
CREATE TABLE public.branches
(
    branch_id INT PRIMARY KEY,
    branch_name TEXT,
    city TEXT
);

-- Create customers table with primary key
CREATE TABLE public.customers
(
    customer_id INT PRIMARY KEY,
    gender TEXT,
    full_name TEXT,
    birth_year INT,
    city TEXT,
    monthly_income_usd INT
);

-- Create loans table with primary key
CREATE TABLE public.loans
(
    loan_id INT PRIMARY KEY,
    customer_id INT,
    loan_type TEXT,
    principal_usd INT,
    term_months INT,
    start_date DATE,
    status TEXT
);

-- Create transactions table (no primary key: the data contains duplicates)
CREATE TABLE public.transactions
(
    transaction_id INT,
    account_id INT,
    transaction_time TIMESTAMP,
    transaction_type TEXT,
    channel TEXT,
    amount_usd NUMERIC(12,2),
    status TEXT
);

-- Set ownership of the tables to the postgres user
ALTER TABLE public.accounts OWNER to postgres;
ALTER TABLE public.branches OWNER to postgres;
ALTER TABLE public.customers OWNER to postgres;
ALTER TABLE public.loans OWNER to postgres;
ALTER TABLE public.transactions OWNER to postgres;