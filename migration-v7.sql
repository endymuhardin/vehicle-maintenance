-- v7: break the full-to-full fuel chain at an odometer log entry.
-- Apply: wrangler d1 execute vehicle-maintenance --local|--remote --file=migration-v7.sql
--
-- NULL = entry continues the chain from the previous fill. Non-NULL = fills
-- between the previous entry and this one went unrecorded; the text says why.
-- Such an entry gets no km/l and its distance/liters are left out of the
-- average — it is the first measurement of a new chain.

ALTER TABLE odometer_logs ADD COLUMN chain_break TEXT;
