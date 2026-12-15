-- Cara Lama (Akan error fatal tanpa try catch)
-- SELECT CAST('ABC' AS INT);
-- Cara Baru (Safe)
SELECT TRY_CAST('ABC' AS INT) AS Result; -- Returns NULL