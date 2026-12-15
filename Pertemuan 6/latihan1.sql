DECLARE @TaxRate DECIMAL(4,2) = 0.10;
DECLARE @BasePrice MONEY = 5000;
SELECT @BasePrice * (1 + @TaxRate) AS TotalPrice;