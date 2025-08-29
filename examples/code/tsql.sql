-- comment
CREATE PROCEDURE dbo.UpdatePrices
    @category NVARCHAR(50),
    @percent  DECIMAL(5, 2) = 5.0
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @total INT = 0, @message NVARCHAR(200);
    DECLARE @prices TABLE (id INT, price MONEY);

    BEGIN TRY
        BEGIN TRANSACTION;
        UPDATE TOP (100) p
        SET p.price = p.price * (1 + @percent / 100)
        OUTPUT inserted.id, inserted.price INTO @prices
        FROM dbo.Products AS p
        WHERE p.category = @category AND p.[name] <> N'Test';

        SELECT @total = COUNT(*) FROM @prices;
        IF @total = 0
            THROW 50001, 'No rows updated', 1;
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        SET @message = ERROR_MESSAGE();
        PRINT @message;
    END CATCH;
END;
GO
