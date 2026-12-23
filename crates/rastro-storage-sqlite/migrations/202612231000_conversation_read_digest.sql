-- A digest of the messages a chat thread's last successful run read: their locations, fields,
-- values and trust classes (ADR 0011, amendment 2026-11-22). A thread whose messages digest
-- otherwise has changed since that run. Null for a meeting, and for a thread extracted before
-- this column: that thread is read once more.
ALTER TABLE conversation ADD COLUMN read_digest TEXT;
