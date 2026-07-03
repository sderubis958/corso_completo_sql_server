USE ScuolaDb;

/*
    BETWEEN
    Serve per filtrare tra valori 
    Compresi in un intervallo

    Es;
        SELECT 
            colonne
        FROM tabella
        wher
    Compresi in un intervallo

    Es;
        SELECT 
            colonne
        FROM tabella
        where colonna BETWEEN valore1 AND valore2
*/

SELECT
    *
FROM Corsi 
WHERE Crediti BETWEEN 7 AND 30

USE ScuolaDb;

/*
	IN(LISTA)

	IN(PANE, POMODORO, UOVA, SALAME, CAVOLO...)

*/
SELECT
    *
FROM Corsi 
WHERE Crediti IN(5, 10, 7, 8, 30); 


SELECT
    *
FROM Corsi 
WHERE NomeCorso IN('SQL Avanzato', 'Angular', 'MySQL', 'Web HTML CSS', 'Git e Versioning'); 
