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


/* create a table called vets*/
CREATE TABLE vets (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    age INTEGER,
    date_of_graduation DATE
);
/* create a junction (join) table called specializations*/
CREATE TABLE specializations (
    vet_id INTEGER,
    species_id INTEGER,
    PRIMARY KEY (vet_id, species_id),
    FOREIGN KEY (vet_id) REFERENCES vets(id),
    FOREIGN KEY (species_id) REFERENCES species(id)
);
/* create a joint table called visit for the relationship between vets and animal tables*/
CREATE TABLE visits (
    animal_id INTEGER,
    vet_id INTEGER,
    visit_date DATE,
    PRIMARY KEY (animal_id, vet_id, visit_date),
    FOREIGN KEY (animal_id) REFERENCES animals(id),
    FOREIGN KEY (vet_id) REFERENCES vets(id)
);

ALTER TABLE owners ADD COLUMN email VARCHAR(120);
