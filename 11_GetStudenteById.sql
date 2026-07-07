-- =============================================
-- Author:		De Rubis
-- Create date: 07/07/2026
-- Description:	Restituisce uno studente in base all'id passata nel parametro
-- RICORDARSI DI EFFETTUARE L'ESECUZIONE DELLA "CREATE PROCEDURE" PER INSERIRE
-- LA STORE PROCEDURE NEL CATALOGO
-- =============================================
CREATE PROCEDURE GetStudenteById 
	-- Add the parameters for the stored procedure here
 -- Add the parameters for the stored procedure here
    @studenteId INT
AS
BEGIN
    SELECT
        StudenteId as [Matricola],
        Nome + ' ' + Cognome as [Nome Completo dello studente],
        ISNULL(Email, 'Non definita') AS Email,
        CodiceFiscale,
        ISNULL(CONVERT(NVARCHAR, DataNascita, 109), 'N/D') as [Data di Nascita],
        ISNULL(Telefono, 0) as Telefono
    FROM Studenti
    WHERE StudenteId = @studenteId
END
GO

-- esecuzione della store procedure

EXEC sp_GetStudenteById 5;
EXEC sp_GetStudenteById @studenteid = 5;
