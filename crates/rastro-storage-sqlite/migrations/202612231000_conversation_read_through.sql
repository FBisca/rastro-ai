-- The newest message evidence a chat thread's last successful run read (ADR 0011, amendment
-- 2026-11-22). Evidence is insert-only and its ids only grow, so a thread holding a newer
-- message observation has changed since that run. Null for a meeting, and for a thread
-- extracted before this column: that thread is read once more.
ALTER TABLE conversation ADD COLUMN read_through INTEGER;
