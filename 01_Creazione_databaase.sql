-- Creazione del Db ==>> ScuolaDb

create database ScuolaDb;
GO;

-- chiamata (uso) del database ScuolaDb
use ScuolaDb;


/*
	Tipi di dati comuni SQL

	|tipo	  |	valore   |
	|---------|----------|
	| INT	  | INTERO   |
	|VARCHAR  | TESTO	 |
	|NVARCHAR | TESTO    |
	|DATE     | DATA     |
	|FLOAT    | DECIMALE |

	sono tipi di dati utilizzati frequentemente in SQL Server.
*/
CREATE TABLE DIM_Git
(
    StudenteId INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(50) NOT NULL,
    Cognome NVARCHAR(50) NOT NULL,
    Email NVARCHAR(150) UNIQUE NULL,
    CodiceFiscale CHAR(16) UNIQUE NOT NULL,
    DataNascita DATE NULL,
    Telefono NVARCHAR(20) UNIQUE NULL
);

-- select per visualizzare il record di una tabella 

-- SELEZIONARE TUTTE LE COLONNE DELLA TABELLA STUDENTI
SELECT *
FROM DIM_Git;

-- CREAZIONE DELLA TABELLA 


-- CREAZIONE DELLA TABELLA 
CREATE TABLE Studenti
(
    StudenteId INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(50) NOT NULL,
    Cognome NVARCHAR(50) NOT NULL,
    Email NVARCHAR(150) UNIQUE NULL,
    CodiceFiscale CHAR(16) UNIQUE NOT NULL,
    DataNascita DATE NULL,
    Telefono NVARCHAR(20) UNIQUE NULL
);

-- select per visualizzare il record di una tabella 

-- SELEZIONARE TUTTE LE COLONNE DELLA TABELLA STUDENTI
SELECT *
FROM Studenti;

/*
 CREATE LA TABELLA Corsi(
	CorsoId ........ univoco
	NomeCorso testo(100) non nullabile
	Descicrizione testo(256) nullabile
	Crediti Intero nullabile
	Durata Intero nullabile
 );
	
*/

CREATE TABLE Corsi
(
    CorsoId INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    NomeCorso NVARCHAR(100) NOT NULL,
    Descrizione NVARCHAR(256),
    Crediti INT,
    Durata INT
);

SELECT *
FROM Corsi;

-- Creazione della tabella dei Docenti
CREATE TABLE Docenti
(
    DocentiId INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(50) NOT NULL,
    Cognome NVARCHAR(50) NOT NULL,
    Email NVARCHAR(50) UNIQUE NULL,
    Specializzazione NVARCHAR(50) NOT NULL
);

SELECT *
FROM Docenti;

-- Creazione della tabella Aule
CREATE TABLE Aule
(
    AulaId INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    NomeAula NVARCHAR(150) NOT NULL,
    Capacita INT NOT NULL
);

SELECT *
FROM Aule;


-- Inserimento dei dati 
-- INSERISCO NELLA TABLE STUDENTI

SELECT *
FROM Studenti;
INSERT INTO Studenti
    (Nome, Cognome, Email, CodiceFiscale, DataNascita, Telefono)
    -- Rapresentano i valori da inserire
VALUES
    ('')





