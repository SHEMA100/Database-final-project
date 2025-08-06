MariaDB [(none)]> create database banking_system_database_design;
Query OK, 1 row affected (0.002 sec)

MariaDB [(none)]> use banking_system_database_design;
Database changed
MariaDB [banking_system_database_design]> CREATE TABLE BRANCH (
    ->     branch_id INT PRIMARY KEY,
    ->     branch_name VARCHAR(50) NOT NULL,
    ->     location VARCHAR(100) NOT NULL,
    ->     phone VARCHAR(15) NOT NULL
    -> );
Query OK, 0 rows affected (0.022 sec)

MariaDB [banking_system_database_design]> CREATE TABLE ACCOUNT_TYPE (
    ->     account_type_id INT PRIMARY KEY,
    ->     name VARCHAR(50) NOT NULL,
    ->     description VARCHAR(200) NOT NULL
    -> );
Query OK, 0 rows affected (0.014 sec)

MariaDB [banking_system_database_design]> CREATE TABLE CUSTOMER (
    ->     customer_id INT PRIMARY KEY,
    ->     first_name VARCHAR(50) NOT NULL,
    ->     last_name VARCHAR(50) NOT NULL,
    ->     national_id VARCHAR(20) NOT NULL UNIQUE,
    ->     phone VARCHAR(15) NOT NULL,
    ->     email VARCHAR(100),
    ->     address VARCHAR(200) NOT NULL,
    ->     branch_id INT NOT NULL,
    ->     FOREIGN KEY (branch_id) REFERENCES BRANCH(branch_id)
    -> );
Query OK, 0 rows affected (0.018 sec)

MariaDB [banking_system_database_design]> CREATE TABLE EMPLOYEE (
    ->     employee_id INT PRIMARY KEY,
    ->     first_name VARCHAR(50) NOT NULL,
    ->     last_name VARCHAR(50) NOT NULL,
    ->     position VARCHAR(50) NOT NULL,
    ->     hire_date DATETIME NOT NULL,
    ->     branch_id INT NOT NULL,
    ->     FOREIGN KEY (branch_id) REFERENCES BRANCH(branch_id)
    -> );
Query OK, 0 rows affected (0.013 sec)

MariaDB [banking_system_database_design]> CREATE TABLE ACCOUNT (
    ->     account_id INT PRIMARY KEY,
    ->     customer_id INT NOT NULL,
    ->     account_type_id INT NOT NULL,
    ->     balance DECIMAL(15,2) NOT NULL,
    ->     opened_date DATETIME NOT NULL,
    ->     status VARCHAR(20) NOT NULL,
    ->     FOREIGN KEY (customer_id) REFERENCES CUSTOMER(customer_id),
    ->     FOREIGN KEY (account_type_id) REFERENCES ACCOUNT_TYPE(account_type_id)
    -> );
Query OK, 0 rows affected (0.016 sec)

MariaDB [banking_system_database_design]> CREATE TABLE TRANSACTION (
    ->     transaction_id INT PRIMARY KEY,
    ->     account_id INT NOT NULL,
    ->     trans_type VARCHAR(20) NOT NULL,
    ->     amount DECIMAL(15,2) NOT NULL,
    ->     trans_date DATETIME NOT NULL,
    ->     FOREIGN KEY (account_id) REFERENCES ACCOUNT(account_id)
    -> );
Query OK, 0 rows affected (0.014 sec)

MariaDB [banking_system_database_design]> CREATE TABLE LOAN (
    ->     loan_id INT PRIMARY KEY,
    ->     account_id INT NOT NULL,
    ->     loan_amount DECIMAL(15,2) NOT NULL,
    ->     interest_rate DECIMAL(5,2) NOT NULL,
    ->     start_date DATETIME NOT NULL,
    ->     duration_months INT NOT NULL,
    ->     FOREIGN KEY (account_id) REFERENCES ACCOUNT(account_id)
    -> );
Query OK, 0 rows affected (0.010 sec)

MariaDB [banking_system_database_design]> CREATE TABLE LOAN_PAYMENT (
    ->     payment_id INT PRIMARY KEY,
    ->     loan_id INT NOT NULL,
    ->     amount_paid DECIMAL(15,2) NOT NULL,
    ->     payment_date DATETIME NOT NULL,
    ->     FOREIGN KEY (loan_id) REFERENCES LOAN(loan_id)
    -> );
Query OK, 0 rows affected (0.014 sec)

MariaDB [banking_system_database_design]> CREATE TABLE EMPLOYEE_ACCOUNT (
    ->     id INT PRIMARY KEY,
    ->     employee_id INT NOT NULL,
    ->     account_id INT NOT NULL,
    ->     assigned_date DATETIME NOT NULL,
    ->     FOREIGN KEY (employee_id) REFERENCES EMPLOYEE(employee_id),
    ->     FOREIGN KEY (account_id) REFERENCES ACCOUNT(account_id)
    -> );
Query OK, 0 rows affected (0.014 sec)

MariaDB [banking_system_database_design]> CREATE TABLE CARD (
    ->     card_id INT PRIMARY KEY,
    ->     card_number VARCHAR(16) NOT NULL UNIQUE,
    ->     account_id INT NOT NULL,
    ->     issue_date DATETIME NOT NULL,
    ->     expiry_date DATETIME NOT NULL,
    ->     FOREIGN KEY (account_id) REFERENCES ACCOUNT(account_id)
    -> );
Query OK, 0 rows affected (0.016 sec)

MariaDB [banking_system_database_design]> CREATE TABLE ATM (
    ->     atm_id INT PRIMARY KEY,
    ->     location VARCHAR(100) NOT NULL,
    ->     branch_id INT NOT NULL,
    ->     status VARCHAR(20) NOT NULL,
    ->     FOREIGN KEY (branch_id) REFERENCES BRANCH(branch_id)
    -> );
Query OK, 0 rows affected (0.013 sec)

MariaDB [banking_system_database_design]> CREATE TABLE SERVICE_REQUEST (
    ->     request_id INT PRIMARY KEY,
    ->     customer_id INT NOT NULL,
    ->     request_type VARCHAR(50) NOT NULL,
    ->     request_date DATETIME NOT NULL,
    ->     status VARCHAR(20) NOT NULL,
    ->     FOREIGN KEY (customer_id) REFERENCES CUSTOMER(customer_id)
    -> );
Query OK, 0 rows affected (0.015 sec)

MariaDB [banking_system_database_design]> show tables;
+------------------------------------------+
| Tables_in_banking_system_database_design |
+------------------------------------------+
| account                                  |
| account_type                             |
| atm                                      |
| branch                                   |
| card                                     |
| customer                                 |
| employee                                 |
| employee_account                         |
| loan                                     |
| loan_payment                             |
| service_request                          |
| transaction                              |
+------------------------------------------+
12 rows in set (0.002 sec)

MariaDB [banking_system_database_design]> INSERT INTO BRANCH VALUES
    -> (1, 'Branch 1', 'City 1', '250749125843'),
    -> (2, 'Branch 2', 'City 2', '250732094304'),
    -> (3, 'Branch 3', 'City 3', '250757230042'),
    -> (4, 'Branch 4', 'City 4', '250771089431'),
    -> (5, 'Branch 5', 'City 5', '250735206846');
Query OK, 5 rows affected (0.010 sec)
Records: 5  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> INSERT INTO ACCOUNT_TYPE VALUES
    -> (1, 'Savings', 'Savings Account'),
    -> (2, 'Current', 'Current Account'),
    -> (3, 'Fixed', 'Fixed Account'),
    -> (4, 'Business', 'Business Account');
Query OK, 4 rows affected (0.003 sec)
Records: 4  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> INSERT INTO CUSTOMER VALUES
    -> (1, 'First1', 'Last1', '11999000001', '250725097671', 'user1@bank.com', 'District 1', 2),
    -> (2, 'First2', 'Last2', '11999000002', '250798912057', 'user2@bank.com', 'District 1', 3),
    -> (3, 'First3', 'Last3', '11999000003', '250786958796', 'user3@bank.com', 'District 4', 4),
    -> (4, 'First4', 'Last4', '11999000004', '250758289695', 'user4@bank.com', 'District 5', 1),
    -> (5, 'First5', 'Last5', '11999000005', '250728710366', 'user5@bank.com', 'District 1', 4),
    -> (6, 'First6', 'Last6', '11999000006', '250788812577', 'user6@bank.com', 'District 2', 2),
    -> (7, 'First7', 'Last7', '11999000007', '250752350018', 'user7@bank.com', 'District 3', 3),
    -> (8, 'First8', 'Last8', '11999000008', '250724663157', 'user8@bank.com', 'District 4', 3),
    -> (9, 'First9', 'Last9', '11999000009', '250775483229', 'user9@bank.com', 'District 5', 2),
    -> (10, 'First10', 'Last10', '11999000010', '250789819066', 'user10@bank.com', 'District 1', 4),
    -> (11, 'First11', 'Last11', '11999000011', '250721559445', 'user11@bank.com', 'District 2', 2),
    -> (12, 'First12', 'Last12', '11999000012', '250737198992', 'user12@bank.com', 'District 3', 5),
    -> (13, 'First13', 'Last13', '11999000013', '250768806979', 'user13@bank.com', 'District 4', 3),
    -> (14, 'First14', 'Last14', '11999000014', '250731263690', 'user14@bank.com', 'District 5', 4),
    -> (15, 'First15', 'Last15', '11999000015', '250776162029', 'user15@bank.com', 'District 1', 5),
    -> (16, 'First16', 'Last16', '11999000016', '250765765965', 'user16@bank.com', 'District 2', 3),
    -> (17, 'First17', 'Last17', '11999000017', '250731994039', 'user17@bank.com', 'District 3', 3),
    -> (18, 'First18', 'Last18', '11999000018', '250767164286', 'user18@bank.com', 'District 4', 2),
    -> (19, 'First19', 'Last19', '11999000019', '250757085243', 'user19@bank.com', 'District 5', 1),
    -> (20, 'First20', 'Last20', '11999000020', '250758339919', 'user20@bank.com', 'District 1', 1);
Query OK, 20 rows affected (0.006 sec)
Records: 20  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> INSERT INTO EMPLOYEE VALUES
    -> (1, 'EmpFirst1', 'EmpLast1', 'Manager', '2016-09-09 00:00:00', 5),
    -> (2, 'EmpFirst2', 'EmpLast2', 'Loan Officer', '2015-08-29 00:00:00', 3),
    -> (3, 'EmpFirst3', 'EmpLast3', 'Teller', '2019-11-25 00:00:00', 4),
    -> (4, 'EmpFirst4', 'EmpLast4', 'Teller', '2016-08-01 00:00:00', 3),
    -> (5, 'EmpFirst5', 'EmpLast5', 'IT Officer', '2016-10-03 00:00:00', 5),
    -> (6, 'EmpFirst6', 'EmpLast6', 'Loan Officer', '2017-12-01 00:00:00', 5),
    -> (7, 'EmpFirst7', 'EmpLast7', 'Loan Officer', '2018-09-17 00:00:00', 2),
    -> (8, 'EmpFirst8', 'EmpLast8', 'Teller', '2018-02-16 00:00:00', 5),
    -> (9, 'EmpFirst9', 'EmpLast9', 'IT Officer', '2019-04-20 00:00:00', 4),
    -> (10, 'EmpFirst10', 'EmpLast10', 'Teller', '2015-02-20 00:00:00', 2),
    -> (11, 'EmpFirst11', 'EmpLast11', 'Manager', '2016-04-03 00:00:00', 1),
    -> (12, 'EmpFirst12', 'EmpLast12', 'Auditor', '2015-10-31 00:00:00', 4),
    -> (13, 'EmpFirst13', 'EmpLast13', 'Teller', '2017-10-22 00:00:00', 3),
    -> (14, 'EmpFirst14', 'EmpLast14', 'Teller', '2018-03-14 00:00:00', 4),
    -> (15, 'EmpFirst15', 'EmpLast15', 'Teller', '2016-12-14 00:00:00', 4),
    -> (16, 'EmpFirst16', 'EmpLast16', 'IT Officer', '2018-07-15 00:00:00', 3),
    -> (17, 'EmpFirst17', 'EmpLast17', 'IT Officer', '2018-12-09 00:00:00', 3),
    -> (18, 'EmpFirst18', 'EmpLast18', 'Teller', '2015-07-07 00:00:00', 3),
    -> (19, 'EmpFirst19', 'EmpLast19', 'Loan Officer', '2018-08-25 00:00:00', 1),
    -> (20, 'EmpFirst20', 'EmpLast20', 'IT Officer', '2015-02-13 00:00:00', 3);
Query OK, 20 rows affected (0.004 sec)
Records: 20  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> INSERT INTO ACCOUNT VALUES
    -> (1, 1, 1, 8180.90, '2021-06-21 00:00:00', 'Active'),
    -> (2, 2, 1, 8971.73, '2019-04-09 00:00:00', 'Active'),
    -> (3, 3, 4, 9852.78, '2020-06-23 00:00:00', 'Active'),
    -> (4, 4, 3, 4700.88, '2018-09-25 00:00:00', 'Active'),
    -> (5, 5, 3, 3670.83, '2021-10-15 00:00:00', 'Active'),
    -> (6, 6, 3, 3609.74, '2018-06-15 00:00:00', 'Active'),
    -> (7, 7, 3, 2281.81, '2022-03-18 00:00:00', 'Active'),
    -> (8, 8, 1, 1333.52, '2023-06-26 00:00:00', 'Active'),
    -> (9, 9, 4, 9594.66, '2021-01-21 00:00:00', 'Active'),
    -> (10, 10, 1, 6005.19, '2021-01-24 00:00:00', 'Active'),
    -> (11, 11, 4, 9505.15, '2018-04-06 00:00:00', 'Active'),
    -> (12, 12, 3, 8487.26, '2023-04-20 00:00:00', 'Active'),
    -> (13, 13, 3, 6891.05, '2023-06-04 00:00:00', 'Active'),
    -> (14, 14, 4, 6379.86, '2022-02-06 00:00:00', 'Active'),
    -> (15, 15, 3, 4373.18, '2022-02-20 00:00:00', 'Active'),
    -> (16, 16, 1, 1411.68, '2019-10-22 00:00:00', 'Active'),
    -> (17, 17, 4, 5925.87, '2020-02-07 00:00:00', 'Active'),
    -> (18, 18, 4, 5731.38, '2021-07-23 00:00:00', 'Active'),
    -> (19, 19, 4, 2088.57, '2019-11-08 00:00:00', 'Active'),
    -> (20, 20, 2, 5013.21, '2018-11-12 00:00:00', 'Active');
Query OK, 20 rows affected (0.007 sec)
Records: 20  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> INSERT INTO TRANSACTION VALUES
    -> (1, 3, 'Withdrawal', 927.15, '2024-03-29 00:00:00'),
    -> (2, 5, 'Withdrawal', 452.08, '2024-03-04 00:00:00'),
    -> (3, 3, 'Deposit', 714.78, '2024-05-12 00:00:00'),
    -> (4, 20, 'Deposit', 317.66, '2024-02-28 00:00:00'),
    -> (5, 7, 'Withdrawal', 347.13, '2024-01-01 00:00:00'),
    -> (6, 1, 'Deposit', 257.36, '2025-04-01 00:00:00'),
    -> (7, 15, 'Withdrawal', 749.42, '2025-07-15 00:00:00'),
    -> (8, 20, 'Withdrawal', 147.50, '2024-01-04 00:00:00'),
    -> (9, 3, 'Withdrawal', 834.31, '2025-05-06 00:00:00'),
    -> (10, 13, 'Deposit', 194.82, '2025-02-02 00:00:00'),
    -> (11, 16, 'Deposit', 650.58, '2025-05-07 00:00:00'),
    -> (12, 11, 'Deposit', 119.20, '2024-07-11 00:00:00'),
    -> (13, 7, 'Withdrawal', 454.11, '2024-01-10 00:00:00'),
    -> (14, 6, 'Deposit', 248.33, '2024-03-02 00:00:00'),
    -> (15, 7, 'Deposit', 273.66, '2025-01-02 00:00:00'),
    -> (16, 10, 'Deposit', 744.10, '2025-01-29 00:00:00'),
    -> (17, 6, 'Withdrawal', 641.84, '2025-02-04 00:00:00'),
    -> (18, 13, 'Deposit', 471.78, '2025-07-19 00:00:00'),
    -> (19, 14, 'Deposit', 937.77, '2024-07-12 00:00:00'),
    -> (20, 14, 'Withdrawal', 227.63, '2025-02-19 00:00:00');
Query OK, 20 rows affected (0.008 sec)
Records: 20  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> INSERT INTO LOAN VALUES
    -> (1, 9, 10706.24, 9.03, '2021-10-05 00:00:00', 36),
    -> (2, 8, 5646.52, 12.89, '2022-10-23 00:00:00', 36),
    -> (3, 4, 17154.21, 12.26, '2020-02-10 00:00:00', 36),
    -> (4, 11, 17660.35, 9.10, '2021-11-27 00:00:00', 36),
    -> (5, 6, 9381.44, 11.68, '2021-11-25 00:00:00', 24),
    -> (6, 15, 14082.56, 14.15, '2020-09-25 00:00:00', 36),
    -> (7, 18, 8591.61, 14.59, '2022-08-30 00:00:00', 36),
    -> (8, 5, 9726.49, 8.24, '2020-02-17 00:00:00', 12),
    -> (9, 15, 10064.83, 5.24, '2022-12-31 00:00:00', 12),
    -> (10, 1, 9643.73, 8.75, '2021-09-21 00:00:00', 24),
    -> (11, 8, 7386.28, 7.70, '2022-03-26 00:00:00', 24),
    -> (12, 15, 7109.16, 8.42, '2022-03-16 00:00:00', 36),
    -> (13, 9, 7492.61, 6.42, '2022-07-13 00:00:00', 12),
    -> (14, 13, 14226.86, 14.26, '2022-09-22 00:00:00', 24),
    -> (15, 18, 13070.92, 11.67, '2021-11-09 00:00:00', 24),
    -> (16, 14, 11044.00, 8.91, '2021-11-12 00:00:00', 12),
    -> (17, 13, 19831.60, 7.10, '2020-03-19 00:00:00', 48),
    -> (18, 3, 14126.90, 7.21, '2022-04-23 00:00:00', 12),
    -> (19, 2, 13126.64, 9.39, '2021-06-16 00:00:00', 48),
    -> (20, 17, 6648.03, 7.64, '2020-10-14 00:00:00', 36);
Query OK, 20 rows affected (0.006 sec)
Records: 20  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> INSERT INTO LOAN_PAYMENT VALUES
    -> (1, 1, 497.60, '2023-12-25 00:00:00'),
    -> (2, 2, 606.25, '2023-04-15 00:00:00'),
    -> (3, 3, 497.22, '2025-05-21 00:00:00'),
    -> (4, 4, 679.04, '2023-05-10 00:00:00'),
    -> (5, 5, 694.88, '2024-04-21 00:00:00'),
    -> (6, 6, 993.64, '2023-03-10 00:00:00'),
    -> (7, 7, 696.33, '2023-02-16 00:00:00'),
    -> (8, 8, 737.33, '2024-03-20 00:00:00'),
    -> (9, 9, 852.53, '2024-05-18 00:00:00'),
    -> (10, 10, 974.05, '2023-03-20 00:00:00'),
    -> (11, 11, 884.78, '2025-01-05 00:00:00'),
    -> (12, 12, 302.59, '2025-02-27 00:00:00'),
    -> (13, 13, 529.08, '2025-03-12 00:00:00'),
    -> (14, 14, 407.62, '2024-04-10 00:00:00'),
    -> (15, 15, 785.34, '2025-01-24 00:00:00'),
    -> (16, 16, 295.12, '2023-08-02 00:00:00'),
    -> (17, 17, 213.93, '2024-08-24 00:00:00'),
    -> (18, 18, 533.37, '2025-01-11 00:00:00'),
    -> (19, 19, 285.18, '2023-02-06 00:00:00'),
    -> (20, 20, 645.46, '2023-04-27 00:00:00');
Query OK, 20 rows affected (0.005 sec)
Records: 20  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> INSERT INTO EMPLOYEE_ACCOUNT VALUES
    -> (1, 1, 2, '2021-04-07 00:00:00'),
    -> (2, 2, 19, '2020-07-19 00:00:00'),
    -> (3, 3, 11, '2020-09-22 00:00:00'),
    -> (4, 4, 18, '2024-06-05 00:00:00'),
    -> (5, 5, 15, '2022-04-15 00:00:00'),
    -> (6, 6, 12, '2024-05-16 00:00:00'),
    -> (7, 7, 12, '2021-02-04 00:00:00'),
    -> (8, 8, 12, '2024-07-12 00:00:00'),
    -> (9, 9, 9, '2024-03-20 00:00:00'),
    -> (10, 10, 13, '2021-05-11 00:00:00'),
    -> (11, 11, 10, '2020-07-18 00:00:00'),
    -> (12, 12, 19, '2022-06-23 00:00:00'),
    -> (13, 13, 6, '2022-08-22 00:00:00'),
    -> (14, 14, 7, '2024-09-09 00:00:00'),
    -> (15, 15, 17, '2022-07-21 00:00:00'),
    -> (16, 16, 13, '2023-07-22 00:00:00'),
    -> (17, 17, 19, '2022-05-19 00:00:00'),
    -> (18, 18, 14, '2022-02-01 00:00:00'),
    -> (19, 19, 15, '2022-07-14 00:00:00'),
    -> (20, 20, 8, '2021-07-23 00:00:00');
Query OK, 20 rows affected (0.008 sec)
Records: 20  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> INSERT INTO CARD VALUES
    -> (1, '4557806262828937', 1, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (2, '4557767547708425', 2, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (3, '4557916601351563', 3, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (4, '4557757874894573', 4, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (5, '4557847165052830', 5, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (6, '4557317559946128', 6, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (7, '4557801854290015', 7, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (8, '4557364035418428', 8, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (9, '4557923178801596', 9, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (10, '4557471183250517', 10, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (11, '4557246773431669', 11, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (12, '4557904226000090', 12, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (13, '4557114313119830', 13, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (14, '4557953934545602', 14, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (15, '4557973138922549', 15, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (16, '4557397977251693', 16, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (17, '4557140863103960', 17, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (18, '4557514439956479', 18, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (19, '4557959673465434', 19, '2023-01-01 00:00:00', '2028-01-01 00:00:00'),
    -> (20, '4557830808519170', 20, '2023-01-01 00:00:00', '2028-01-01 00:00:00');
Query OK, 20 rows affected (0.006 sec)
Records: 20  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> INSERT INTO ATM VALUES
    -> (1, 'Location 1', 2, 'Out of Service'),
    -> (2, 'Location 2', 2, 'Out of Service'),
    -> (3, 'Location 3', 1, 'Working'),
    -> (4, 'Location 4', 2, 'Out of Service'),
    -> (5, 'Location 5', 1, 'Working'),
    -> (6, 'Location 6', 2, 'Working'),
    -> (7, 'Location 7', 5, 'Out of Service'),
    -> (8, 'Location 8', 2, 'Out of Service'),
    -> (9, 'Location 9', 5, 'Working'),
    -> (10, 'Location 10', 2, 'Out of Service'),
    -> (11, 'Location 11', 4, 'Working'),
    -> (12, 'Location 12', 3, 'Out of Service'),
    -> (13, 'Location 13', 2, 'Working'),
    -> (14, 'Location 14', 5, 'Out of Service'),
    -> (15, 'Location 15', 4, 'Working'),
    -> (16, 'Location 16', 3, 'Working'),
    -> (17, 'Location 17', 4, 'Working'),
    -> (18, 'Location 18', 4, 'Out of Service'),
    -> (19, 'Location 19', 5, 'Out of Service'),
    -> (20, 'Location 20', 1, 'Working');
Query OK, 20 rows affected (0.005 sec)
Records: 20  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> INSERT INTO SERVICE_REQUEST VALUES
    -> (1, 1, 'Card Replacement', '2025-06-02 00:00:00', 'Resolved'),
    -> (2, 2, 'Update Info', '2025-01-27 00:00:00', 'Pending'),
    -> (3, 3, 'Loan Inquiry', '2025-07-03 00:00:00', 'Pending'),
    -> (4, 4, 'Update Info', '2025-02-18 00:00:00', 'Pending'),
    -> (5, 5, 'Loan Inquiry', '2024-06-23 00:00:00', 'Pending'),
    -> (6, 6, 'Update Info', '2025-02-02 00:00:00', 'Pending'),
    -> (7, 7, 'Update Info', '2025-06-29 00:00:00', 'Pending'),
    -> (8, 8, 'Update Info', '2024-03-24 00:00:00', 'Resolved'),
    -> (9, 9, 'Update Info', '2025-05-30 00:00:00', 'Resolved'),
    -> (10, 10, 'Update Info', '2024-03-06 00:00:00', 'Pending'),
    -> (11, 11, 'Card Replacement', '2025-07-31 00:00:00', 'Pending'),
    -> (12, 12, 'Update Info', '2024-03-01 00:00:00', 'Resolved'),
    -> (13, 13, 'Update Info', '2025-05-05 00:00:00', 'Resolved'),
    -> (14, 14, 'Card Replacement', '2024-05-25 00:00:00', 'Pending'),
    -> (15, 15, 'Card Replacement', '2025-04-19 00:00:00', 'Pending'),
    -> (16, 16, 'Update Info', '2024-06-08 00:00:00', 'Pending'),
    -> (17, 17, 'Card Replacement', '2024-04-13 00:00:00', 'Resolved'),
    -> (18, 18, 'Update Info', '2024-12-24 00:00:00', 'Resolved'),
    -> (19, 19, 'Card Replacement', '2024-09-17 00:00:00', 'Resolved'),
    -> (20, 20, 'Update Info', '2025-07-19 00:00:00', 'Resolved');
Query OK, 20 rows affected (0.006 sec)
Records: 20  Duplicates: 0  Warnings: 0

MariaDB [banking_system_database_design]> SELECT DISTINCT c.customer_id, c.first_name, c.last_name
    -> FROM CUSTOMER c
    -> JOIN ACCOUNT a ON c.customer_id = a.customer_id
    -> JOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id;
+-------------+------------+-----------+
| customer_id | first_name | last_name |
+-------------+------------+-----------+
|          11 | First11    | Last11    |
|           6 | First6     | Last6     |
|          15 | First15    | Last15    |
|          13 | First13    | Last13    |
|          14 | First14    | Last14    |
+-------------+------------+-----------+
5 rows in set (0.012 sec)

MariaDB [banking_system_database_design]> SELECT DISTINCT c.customer_id, c.first_name, c.last_nameFROM CUSTOMER cJOIN ACCOUNT a ON c.customer_id = a.customer_idJOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_idJOIN CARD cd ON a.account_id = cd.account_idJOIN TRANSACTION t ON a.account_id = t.account_idJOIN LOAN l ON a.account_id = l.account_idJOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_idJOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'cJOIN ACCOUNT a ON c.customer_id = a.customer_idJOIN EMPLOYEE_ACCOUNT ea ON a...' at line 1
MariaDB [banking_system_database_design]> SELECT DISTINCT c.customer_id, c.first_name, c.last_name
    -> FROM CUSTOMER c
    -> JOIN ACCOUNT a ON c.customer_id = a.customer_id
    -> JOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id;
+-------------+------------+-----------+
| customer_id | first_name | last_name |
+-------------+------------+-----------+
|          11 | First11    | Last11    |
|           6 | First6     | Last6     |
|          15 | First15    | Last15    |
|          13 | First13    | Last13    |
|          14 | First14    | Last14    |
+-------------+------------+-----------+
5 rows in set (0.002 sec)

MariaDB [banking_system_database_design]> SELECT DISTINCT c.customer_id, c.first_name, c.last_name
    ->     -> FROM CUSTOMER c
    -> ;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near '> FROM CUSTOMER c' at line 2
MariaDB [banking_system_database_design]> -- We want to find customers who: Have an account managed by a bank worker (employee),
MariaDB [banking_system_database_design]>   got a bank card,
    ->   Made at least one transaction (like deposit or withdrawal),
    ->   Took a loan,
    ->   Repaid that loan,
    ->   And also contacted the bank for help (made a service request).
    -> SELECT DISTINCT c.customer_id, c.first_name, c.last_nameFROM CUSTOMER cJOIN ACCOUNT a ON c.customer_id = a.customer_idJOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_idJOIN CARD cd ON a.account_id = cd.account_idJOIN TRANSACTION t ON a.account_id = t.account_idJOIN LOAN l ON a.account_id = l.account_idJOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_idJOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id
    -> ;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'got a bank card,
  Made at least one transaction (like deposit or withdrawal)...' at line 1
MariaDB [banking_system_database_design]> -- We want to find customers who: Have an account managed by a bank worker (employee),got a bank card,Made at least one transaction (like deposit or withdrawal),Took a loan,Repaid that loan,And also contacted the bank for help (made a service request).
MariaDB [banking_system_database_design]> SELECT DISTINCT c.customer_id, c.first_name, c.last_name
    -> FROM CUSTOMER c
    -> JOIN ACCOUNT a ON c.customer_id = a.customer_id
    -> JOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id;
+-------------+------------+-----------+
| customer_id | first_name | last_name |
+-------------+------------+-----------+
|          11 | First11    | Last11    |
|           6 | First6     | Last6     |
|          15 | First15    | Last15    |
|          13 | First13    | Last13    |
|          14 | First14    | Last14    |
+-------------+------------+-----------+
5 rows in set (0.123 sec)

MariaDB [banking_system_database_design]> -- We want to find employees who are assigned to accounts that: Belong to customers who still have a loan (active),That loan has been paid (at least once),Have a card connected to that account,The card works with an ATM,And the customer also contacted the bank with a service request.
MariaDB [banking_system_database_design]> SELECT DISTINCT e.employee_id, e.first_name, e.last_name
    -> FROM EMPLOYEE e
    -> JOIN EMPLOYEE_ACCOUNT ea ON e.employee_id = ea.employee_id
    -> JOIN ACCOUNT a ON ea.account_id = a.account_id
    -> JOIN CUSTOMER c ON a.customer_id = c.customer_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN ATM atm ON cd.card_id = atm.atm_id
    -> JOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id;
+-------------+------------+-----------+
| employee_id | first_name | last_name |
+-------------+------------+-----------+
|           1 | EmpFirst1  | EmpLast1  |
|           3 | EmpFirst3  | EmpLast3  |
|           4 | EmpFirst4  | EmpLast4  |
|           5 | EmpFirst5  | EmpLast5  |
|           9 | EmpFirst9  | EmpLast9  |
|          10 | EmpFirst10 | EmpLast10 |
|          13 | EmpFirst13 | EmpLast13 |
|          15 | EmpFirst15 | EmpLast15 |
|          16 | EmpFirst16 | EmpLast16 |
|          18 | EmpFirst18 | EmpLast18 |
|          19 | EmpFirst19 | EmpLast19 |
|          20 | EmpFirst20 | EmpLast20 |
+-------------+------------+-----------+
12 rows in set (0.005 sec)

MariaDB [banking_system_database_design]> -- We want customers who: Have all types of accounts (e.g., Savings, Current, Fixed, Business), Took at least one loan, Paid at least one loan payment, Made transactions, Got a card, And also contacted the bank.
MariaDB [banking_system_database_design]> SELECT c.customer_id, c.first_name, c.last_name
    -> FROM CUSTOMER c
    -> WHERE NOT EXISTS (
    ->     SELECT account_type_id FROM ACCOUNT_TYPE
    ->     EXCEPT
    ->     SELECT a.account_type_id FROM ACCOUNT a WHERE a.customer_id = c.customer_id
    -> )
    -> AND EXISTS (SELECT 1 FROM LOAN l JOIN ACCOUNT a ON l.account_id = a.account_id WHERE a.customer_id = c.customer_id)
    -> AND EXISTS (SELECT 1 FROM LOAN_PAYMENT lp JOIN LOAN l ON lp.loan_id = l.loan_id JOIN ACCOUNT a ON l.account_id = a.account_id WHERE a.customer_id = c.customer_id)
    -> AND EXISTS (SELECT 1 FROM TRANSACTION t JOIN ACCOUNT a ON t.account_id = a.account_id WHERE a.customer_id = c.customer_id)
    -> AND EXISTS (SELECT 1 FROM CARD cd JOIN ACCOUNT a ON cd.account_id = a.account_id WHERE a.customer_id = c.customer_id)
    -> AND EXISTS (SELECT 1 FROM SERVICE_REQUEST sr WHERE sr.customer_id = c.customer_id);
Empty set (0.028 sec)

MariaDB [banking_system_database_design]> -- Query 4: Get a report of each branch with total number of employees, number of customers,
MariaDB [banking_system_database_design]> -- number of accounts held by those customers, number of loans issued, total loan payments made,
MariaDB [banking_system_database_design]> -- and number of cards issued in that branch.
MariaDB [banking_system_database_design]> SELECT
    ->     b.branch_id,
    ->     b.branch_name,
    ->     COUNT(DISTINCT e.employee_id) AS employee_count,
    ->     COUNT(DISTINCT c.customer_id) AS customer_count,
    ->     COUNT(DISTINCT a.account_id) AS account_count,
    ->     COUNT(DISTINCT l.loan_id) AS loan_count,
    ->     COALESCE(SUM(lp.amount_paid), 0) AS total_loan_payments,
    ->     COUNT(DISTINCT cd.card_id) AS card_count
    -> FROM BRANCH b
    -> LEFT JOIN EMPLOYEE e ON b.branch_id = e.branch_id
    -> LEFT JOIN CUSTOMER c ON b.branch_id = c.branch_id
    -> LEFT JOIN ACCOUNT a ON c.customer_id = a.customer_id
    -> LEFT JOIN LOAN l ON a.account_id = l.account_id
    -> LEFT JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> LEFT JOIN CARD cd ON a.account_id = cd.account_id
    -> GROUP BY b.branch_id, b.branch_name;
+-----------+-------------+----------------+----------------+---------------+------------+---------------------+------------+
| branch_id | branch_name | employee_count | customer_count | account_count | loan_count | total_loan_payments | card_count |
+-----------+-------------+----------------+----------------+---------------+------------+---------------------+------------+
|         1 | Branch 1    |              2 |              3 |             3 |          1 |              994.44 |          3 |
|         2 | Branch 2    |              2 |              5 |             5 |          7 |             9712.64 |          5 |
|         3 | Branch 3    |              7 |              6 |             6 |          6 |            21302.54 |          6 |
|         4 | Branch 4    |              5 |              4 |             4 |          3 |             7829.10 |          4 |
|         5 | Branch 5    |              4 |              2 |             2 |          3 |             8595.04 |          2 |
+-----------+-------------+----------------+----------------+---------------+------------+---------------------+------------+
5 rows in set (0.013 sec)

MariaDB [banking_system_database_design]> -- Employees responsible for accounts with cards, transactions, loans with payments, and ATM-linked cards
MariaDB [banking_system_database_design]> SELECT
    ->     e.employee_id,
    ->     e.first_name AS employee_first_name,
    ->     e.last_name AS employee_last_name,
    ->     c.customer_id,
    ->     c.first_name AS customer_first_name,
    ->     c.last_name AS customer_last_name,
    ->     sr.request_id,
    ->     sr.request_type,
    ->     sr.request_date,
    ->     sr.status AS request_status
    -> FROM EMPLOYEE e
    -> JOIN EMPLOYEE_ACCOUNT ea ON e.employee_id = ea.employee_id
    -> JOIN ACCOUNT a ON ea.account_id = a.account_id
    -> JOIN CUSTOMER c ON a.customer_id = c.customer_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN ATM atm ON cd.atm_id = atm.atm_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id
    -> GROUP BY
    ->     e.employee_id, e.first_name, e.last_name,
    ->     c.customer_id, c.first_name, c.last_name,
    ->     sr.request_id, sr.request_type, sr.request_date, sr.status;
ERROR 1054 (42S22): Unknown column 'cd.atm_id' in 'ON'
MariaDB [banking_system_database_design]> show tables;
+------------------------------------------+
| Tables_in_banking_system_database_design |
+------------------------------------------+
| account                                  |
| account_type                             |
| atm                                      |
| branch                                   |
| card                                     |
| customer                                 |
| employee                                 |
| employee_account                         |
| loan                                     |
| loan_payment                             |
| service_request                          |
| transaction                              |
+------------------------------------------+
12 rows in set (0.008 sec)

MariaDB [banking_system_database_design]> select * from atm;
+--------+-------------+-----------+----------------+
| atm_id | location    | branch_id | status         |
+--------+-------------+-----------+----------------+
|      1 | Location 1  |         2 | Out of Service |
|      2 | Location 2  |         2 | Out of Service |
|      3 | Location 3  |         1 | Working        |
|      4 | Location 4  |         2 | Out of Service |
|      5 | Location 5  |         1 | Working        |
|      6 | Location 6  |         2 | Working        |
|      7 | Location 7  |         5 | Out of Service |
|      8 | Location 8  |         2 | Out of Service |
|      9 | Location 9  |         5 | Working        |
|     10 | Location 10 |         2 | Out of Service |
|     11 | Location 11 |         4 | Working        |
|     12 | Location 12 |         3 | Out of Service |
|     13 | Location 13 |         2 | Working        |
|     14 | Location 14 |         5 | Out of Service |
|     15 | Location 15 |         4 | Working        |
|     16 | Location 16 |         3 | Working        |
|     17 | Location 17 |         4 | Working        |
|     18 | Location 18 |         4 | Out of Service |
|     19 | Location 19 |         5 | Out of Service |
|     20 | Location 20 |         1 | Working        |
+--------+-------------+-----------+----------------+
20 rows in set (0.003 sec)

MariaDB [banking_system_database_design]> SELECT DISTINCT e.first_name AS employee_first_name, e.last_name AS employee_last_name,
    ->        c.first_name AS customer_first_name, c.last_name AS customer_last_name, sr.request_type, sr.status
    -> FROM EMPLOYEE e
    -> JOIN EMPLOYEE_ACCOUNT ea ON e.employee_id = ea.employee_id
    -> JOIN ACCOUNT a ON ea.account_id = a.account_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN ATM atm ON cd.card_id = atm.atm_id
    -> JOIN CUSTOMER c ON a.customer_id = c.customer_id
    -> JOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id;
+---------------------+--------------------+---------------------+--------------------+------------------+----------+
| employee_first_name | employee_last_name | customer_first_name | customer_last_name | request_type     | status   |
+---------------------+--------------------+---------------------+--------------------+------------------+----------+
| EmpFirst3           | EmpLast3           | First11             | Last11             | Card Replacement | Pending  |
| EmpFirst5           | EmpLast5           | First15             | Last15             | Card Replacement | Pending  |
| EmpFirst10          | EmpLast10          | First13             | Last13             | Update Info      | Resolved |
| EmpFirst13          | EmpLast13          | First6              | Last6              | Update Info      | Pending  |
| EmpFirst16          | EmpLast16          | First13             | Last13             | Update Info      | Resolved |
| EmpFirst18          | EmpLast18          | First14             | Last14             | Card Replacement | Pending  |
| EmpFirst19          | EmpLast19          | First15             | Last15             | Card Replacement | Pending  |
+---------------------+--------------------+---------------------+--------------------+------------------+----------+
7 rows in set (0.005 sec)

MariaDB [banking_system_database_design]> -- Identify accounts that are linked to customers, have transactions, loans, and loan
MariaDB [banking_system_database_design]> -- payments, and are assigned to employees who are working in branches that issued
MariaDB [banking_system_database_design]> -- cards connected to working ATMs.
MariaDB [banking_system_database_design]>
MariaDB [banking_system_database_design]> SELECT DISTINCT a.account_id
    -> FROM ACCOUNT a
    -> JOIN CUSTOMER c ON a.customer_id = c.customer_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_id
    -> JOIN EMPLOYEE e ON ea.employee_id = e.employee_id
    -> JOIN BRANCH b ON e.branch_id = b.branch_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN ATM atm ON cd.card_id = atm.atm_id AND atm.status = 'Working';
+------------+
| account_id |
+------------+
|         15 |
|         13 |
|          6 |
|         11 |
+------------+
4 rows in set (0.006 sec)

MariaDB [banking_system_database_design]> -- Find the names of customers who have made transactions in 2025 using accounts
MariaDB [banking_system_database_design]> -- linked to loans, and whose loan repayments are greater than the total amount
MariaDB [banking_system_database_design]> -- transacted. Ensure these accounts are assigned to employees and have issued
MariaDB [banking_system_database_design]> -- cards associated with ATMs.
MariaDB [banking_system_database_design]> SELECT DISTINCT c.customer_id, c.first_name, c.last_name
    -> FROM CUSTOMER c
    -> JOIN ACCOUNT a ON c.customer_id = a.customer_id
    -> JOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN ATM atm ON cd.card_id = atm.atm_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id AND EXTRACT(YEAR FROM t.trans_date) = 2025
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> GROUP BY c.customer_id, c.first_name, c.last_name
    -> HAVING SUM(lp.amount_paid) > SUM(t.amount);
+-------------+------------+-----------+
| customer_id | first_name | last_name |
+-------------+------------+-----------+
|           6 | First6     | Last6     |
|          14 | First14    | Last14    |
+-------------+------------+-----------+
2 rows in set (0.005 sec)

MariaDB [banking_system_database_design]> -- Generate a report showing which customer service requests were submitted by
MariaDB [banking_system_database_design]> -- customers who own accounts with transactions, loans, loan payments, cards, and
MariaDB [banking_system_database_design]> -- those accounts are handled by employees working in specific branches.
MariaDB [banking_system_database_design]>
MariaDB [banking_system_database_design]> -- 8. Service requests with linked customers having all required conditions
MariaDB [banking_system_database_design]> SELECT sr.*
    -> FROM SERVICE_REQUEST sr
    -> JOIN CUSTOMER c ON sr.customer_id = c.customer_id
    -> JOIN ACCOUNT a ON c.customer_id = a.customer_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_id
    -> JOIN EMPLOYEE e ON ea.employee_id = e.employee_id
    -> JOIN BRANCH b ON e.branch_id = b.branch_id;
+------------+-------------+------------------+---------------------+----------+
| request_id | customer_id | request_type     | request_date        | status   |
+------------+-------------+------------------+---------------------+----------+
|         15 |          15 | Card Replacement | 2025-04-19 00:00:00 | Pending  |
|         15 |          15 | Card Replacement | 2025-04-19 00:00:00 | Pending  |
|         15 |          15 | Card Replacement | 2025-04-19 00:00:00 | Pending  |
|         13 |          13 | Update Info      | 2025-05-05 00:00:00 | Resolved |
|         13 |          13 | Update Info      | 2025-05-05 00:00:00 | Resolved |
|         13 |          13 | Update Info      | 2025-05-05 00:00:00 | Resolved |
|         13 |          13 | Update Info      | 2025-05-05 00:00:00 | Resolved |
|          6 |           6 | Update Info      | 2025-02-02 00:00:00 | Pending  |
|          6 |           6 | Update Info      | 2025-02-02 00:00:00 | Pending  |
|         13 |          13 | Update Info      | 2025-05-05 00:00:00 | Resolved |
|         13 |          13 | Update Info      | 2025-05-05 00:00:00 | Resolved |
|         13 |          13 | Update Info      | 2025-05-05 00:00:00 | Resolved |
|         13 |          13 | Update Info      | 2025-05-05 00:00:00 | Resolved |
|         14 |          14 | Card Replacement | 2024-05-25 00:00:00 | Pending  |
|         14 |          14 | Card Replacement | 2024-05-25 00:00:00 | Pending  |
|         11 |          11 | Card Replacement | 2025-07-31 00:00:00 | Pending  |
|         15 |          15 | Card Replacement | 2025-04-19 00:00:00 | Pending  |
|         15 |          15 | Card Replacement | 2025-04-19 00:00:00 | Pending  |
|         15 |          15 | Card Replacement | 2025-04-19 00:00:00 | Pending  |
+------------+-------------+------------------+---------------------+----------+
19 rows in set (0.005 sec)

MariaDB [banking_system_database_design]> -- List all ATMs that are linked to cards issued for accounts with active loans and
MariaDB [banking_system_database_design]> -- recent transactions. The accounts should be managed by an employee and belong
MariaDB [banking_system_database_design]> -- to customers who submitted service requests in 2024 or 2025.
MariaDB [banking_system_database_design]>
MariaDB [banking_system_database_design]> -- 9. ATMs linked to qualified cards and customers
MariaDB [banking_system_database_design]> SELECT DISTINCT atm.*
    -> FROM ATM atm
    ->
    -> JOIN CARD cd ON atm.atm_id = cd.card_id
    -> JOIN ACCOUNT a ON cd.account_id = a.account_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_id
    -> JOIN CUSTOMER c ON a.customer_id = c.customer_id
    -> JOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id
    -> WHERE EXTRACT(YEAR FROM sr.request_date) IN (2024, 2025);
+--------+-------------+-----------+----------------+
| atm_id | location    | branch_id | status         |
+--------+-------------+-----------+----------------+
|      6 | Location 6  |         2 | Working        |
|     11 | Location 11 |         4 | Working        |
|     13 | Location 13 |         2 | Working        |
|     14 | Location 14 |         5 | Out of Service |
|     15 | Location 15 |         4 | Working        |
+--------+-------------+-----------+----------------+
5 rows in set (0.005 sec)

MariaDB [banking_system_database_design]> -- Query 10: Branches with >3 customers having active loans, payments, cards, transactions, and service requests
MariaDB [banking_system_database_design]> -- We want to list branches where: At least 4 customers (more than 3) have: Active loans, Made loan payments, Got cards,
MariaDB [banking_system_database_design]> -- Made transactions, Asked for help (service request), And their accounts are assigned to employees.
MariaDB [banking_system_database_design]> SELECT
    ->     b.branch_id,
    ->     b.branch_name,
    ->     b.location AS branch_location,
    ->     COUNT(DISTINCT c.customer_id) AS customer_count
    -> FROM BRANCH b
    -> JOIN EMPLOYEE e ON b.branch_id = e.branch_id
    -> JOIN EMPLOYEE_ACCOUNT ea ON e.employee_id = ea.employee_id
    -> JOIN ACCOUNT a ON ea.account_id = a.account_id
    -> JOIN CUSTOMER c ON a.customer_id = c.customer_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id
    -> WHERE a.status = 'Active'
    -> GROUP BY b.branch_id, b.branch_name, b.location
    -> HAVING COUNT(DISTINCT c.customer_id) > 3
    -> ORDER BY customer_count DESC;
Empty set (0.003 sec)

MariaDB [banking_system_database_design]> SELECT b.branch_id, b.branch_name, COUNT(DISTINCT c.customer_id) AS qualifying_customers
    -> FROM BRANCH b
    -> JOIN CUSTOMER c ON b.branch_id = c.branch_id
    -> JOIN ACCOUNT a ON c.customer_id = a.customer_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id
    -> JOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_id
    -> JOIN EMPLOYEE e ON ea.employee_id = e.employee_id
    -> GROUP BY b.branch_id, b.branch_name
    -> HAVING COUNT(DISTINCT c.customer_id) > 3;
Empty set (0.002 sec)

MariaDB [banking_system_database_design]> SELECT b.branch_id, b.branch_name, COUNT(DISTINCT c.customer_id) AS qualifying_customers
    -> FROM BRANCH b
    -> JOIN CUSTOMER c ON b.branch_id = c.branch_id
    -> JOIN ACCOUNT a ON c.customer_id = a.customer_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id
    -> JOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_id
    -> JOIN EMPLOYEE e ON ea.employee_id = e.employee_id
    -> GROUP BY b.branch_id, b.branch_name
    -> HAVING COUNT(DISTINCT c.customer_id) > 3;SELECT b.branch_id, b.branch_name, COUNT(DISTINCT c.customer_id) AS qualifying_customers
Empty set (0.004 sec)

    -> FROM BRANCH b
    -> JOIN CUSTOMER c ON b.branch_id = c.branch_id
    -> JOIN ACCOUNT a ON c.customer_id = a.customer_id
    -> JOIN TRANSACTION t ON a.account_id = t.account_id
    -> JOIN LOAN l ON a.account_id = l.account_id
    -> JOIN LOAN_PAYMENT lp ON l.loan_id = lp.loan_id
    -> JOIN CARD cd ON a.account_id = cd.account_id
    -> JOIN SERVICE_REQUEST sr ON c.customer_id = sr.customer_id
    -> JOIN EMPLOYEE_ACCOUNT ea ON a.account_id = ea.account_id
    -> JOIN EMPLOYEE e ON ea.employee_id = e.employee_id
    -> GROUP BY b.branch_id, b.branch_name
    -> HAVING COUNT(DISTINCT c.customer_id) > 3;