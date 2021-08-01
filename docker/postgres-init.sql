-- Each service gets its own logical database to enforce separation.
CREATE DATABASE inventory;
CREATE DATABASE payments;
-- The default 'orders' DB is already created by POSTGRES_DB env var; order-service uses it.
