-- CBSUA Supply Office: MySQL accounts and least-privilege grants
-- Run as a MySQL administrator AFTER setup.php has created the database/tables.
-- Replace both password placeholders with different strong, unique passwords.
-- The host '127.0.0.1' matches the project's default DB_HOST in db_config.php.
-- Change it to the database server's observed client host when deploying elsewhere.
--
-- These are MySQL connection accounts, not the application's admin/staff accounts
-- stored in the `users` table. The application authenticates those roles itself.

-- Application runtime account.
CREATE USER IF NOT EXISTS 'admin'@'127.0.0.1'
    IDENTIFIED BY 'Admin123!';

-- The application reads users to authenticate and display reviewer/handler names.
GRANT SELECT ON cbsua_supply_office.users
    TO 'admin'@'127.0.0.1';

-- Login attempts are append-only from the application.
GRANT INSERT ON cbsua_supply_office.login_logs
    TO 'admin'@'127.0.0.1';

-- Inventory and supplier records can be read, added, and edited by the application.
GRANT SELECT, INSERT, UPDATE ON cbsua_supply_office.inventory_items
    TO 'admin'@'127.0.0.1';
GRANT SELECT, INSERT, UPDATE ON cbsua_supply_office.suppliers
    TO 'admin'@'127.0.0.1';

-- Requests may be created and reviewed; receipts and issuances are append-only.
GRANT SELECT, INSERT, UPDATE ON cbsua_supply_office.stock_requests
    TO 'admin'@'127.0.0.1';
GRANT SELECT, INSERT ON cbsua_supply_office.stock_receipts
    TO 'admin'@'127.0.0.1';
GRANT SELECT, INSERT ON cbsua_supply_office.stock_issuances
    TO 'admin'@'127.0.0.1';


CREATE USER IF NOT EXISTS 'staff'@'127.0.0.1'
    IDENTIFIED BY 'Staff123!';

GRANT SELECT ON cbsua_supply_office.inventory_items
    TO 'staff'@'127.0.0.1';
GRANT SELECT ON cbsua_supply_office.suppliers
    TO 'staff'@'127.0.0.1';
GRANT SELECT ON cbsua_supply_office.stock_requests
    TO 'staff'@'127.0.0.1';
GRANT SELECT ON cbsua_supply_office.stock_receipts
    TO 'staff'@'127.0.0.1';
GRANT SELECT ON cbsua_supply_office.stock_issuances
    TO 'staff'@'127.0.0.1';



CREATE USER IF NOT EXISTS 'cbsua_end_user'@'127.0.0.1'
    IDENTIFIED BY 'REPLACE_WITH_ANOTHER_STRONG_PASSWORD';

GRANT SELECT ON cbsua_supply_office.inventory_items
    TO 'cbsua_end_user'@'127.0.0.1';
GRANT SELECT ON cbsua_supply_office.suppliers
    TO 'cbsua_end_user'@'127.0.0.1';
GRANT INSERT ON cbsua_supply_office.stock_requests
    TO 'cbsua_end_user'@'127.0.0.1';

-- Review effective permissions.
SHOW GRANTS FOR 'admin'@'127.0.0.1';
SHOW GRANTS FOR 'staff'@'127.0.0.1';
SHOW GRANTS FOR 'cbsua_end_user'@'127.0.0.1';
