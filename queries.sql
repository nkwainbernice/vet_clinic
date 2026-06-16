-- Find all animals whose name ends in mon
SELECT * FROM animals WHERE name LIKE '%mon';

-- Animals born between 2016 and 2019
SELECT name FROM animals
WHERE date_of_birth BETWEEN '2016-01-01' AND '2019-12-31';

-- Neutered animals with less than 3 escape attempts
SELECT name FROM animals
WHERE neutered = TRUE AND escape_attempts < 3;

-- Birth dates of Agumon and Pikachu
SELECT date_of_birth FROM animals
WHERE name IN ('Agumon', 'Pikachu');

-- Animals weighing more than 10.5kg
SELECT name, escape_attempts FROM animals
WHERE weight_kg > 10.5;

-- All neutered animals
SELECT * FROM animals
WHERE neutered = TRUE;

-- Animals not named Gabumon
SELECT * FROM animals
WHERE name <> 'Gabumon';

-- Animals weighing between 10.4kg and 17.3kg
SELECT * FROM animals
WHERE weight_kg BETWEEN 10.4 AND 17.3;


BEGIN;

UPDATE animals
SET species = 'unspecified';

SELECT id, name, species
FROM animals;

ROLLBACK;

SELECT id, name, species
FROM animals;

BEGIN;

DELETE FROM animals
WHERE date_of_birth > '2022-01-01';

SAVEPOINT delete_animals;

UPDATE animals
SET weight_kg = weight_kg * -1;

ROLLBACK TO SAVEPOINT delete_animals;

UPDATE animals
SET weight_kg = weight_kg * -1
WHERE weight_kg < 0;

COMMIT;
--aggregate functions used in questioning
SELECT COUNT(*) AS total_animals
FROM animals;

SELECT COUNT(*) AS never_escaped
FROM animals
WHERE escape_attempts = 0;

SELECT ROUND(AVG(weight_kg), 2) AS average_weight
FROM animals;

SELECT neutered,
       SUM(escape_attempts) AS total_escape_attempts
FROM animals
GROUP BY neutered;

UPDATE animals
SET species = 'Digimon'
WHERE name LIKE '%mon';

UPDATE animals
SET species = 'Pokemon'
WHERE species IS NULL;

SELECT species,
       MIN(weight_kg) AS min_weight,
       MAX(weight_kg) AS max_weight
FROM animals
GROUP BY species;

SELECT species,
       ROUND(AVG(escape_attempts), 2) AS avg_escape_attempts
FROM animals
WHERE date_of_birth BETWEEN '1990-01-01' AND '2000-12-31'
GROUP BY species;