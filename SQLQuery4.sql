-- JOIN / INNER JOIN
/*
SELECT
	colonne
FROM tabella1
JOIN tabella2
	ON tablella1.colonna_tablella1_Id  = tablella2.colonna_tablella2_Id


	Studenti
		studenteId = 1;

	Iscrizioni
		studenteId = 1;
*/

-- Esempio1:
SELECT
    *
FROM Studenti AS s
    JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId;


-- Restituire la lista degli studenti scritti senza data di nascita
