CREATE TABLE animals (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    date_of_birth DATE,
    escape_attempts INT,
    neutered BOOLEAN,
    weight_kg DECIMAL(5,2),
    
);
/* add a column species with auto increment and primary key*/
CREATE TABLE species (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);
/* Alter animals table to add species column*/
ALTER TABLE animals ADD COLUMN species VARCHAR(100);
/* remove the column species*/
ALTER TABLE animals
DROP COLUMN species;
/* add the species_id*/
ALTER TABLE animals
ADD COLUMN species_id INT;
-- foreign key constraint
ALTER TABLE animals
ADD CONSTRAINT fk_species
FOREIGN KEY (species_id)
REFERENCES species(id);

/* add the owner_id column*/
ALTER TABLE animals
ADD COLUMN owner_id INT;


