CREATE TABLE Trams (
    tram_id SERIAL PRIMARY KEY,
    depot_number INTEGER NOT NULL CHECK (depot_number BETWEEN 1 AND 10),
    model VARCHAR(50) NOT NULL,
    year_built INTEGER CHECK (year_built BETWEEN 1900 AND 2026),
    overhaul_date DATE,
    total_seats INTEGER CHECK (total_seats > 0),
    seated_places INTEGER CHECK (seated_places > 0),
    length_m NUMERIC(5,2),
    bogies_count INTEGER,
    sections_count INTEGER
);

CREATE TABLE Coupling_composition (
    coupling_id INTEGER NOT NULL,
    tram_id INTEGER NOT NULL,
    is_lead BOOLEAN NOT NULL DEFAULT false,
    wagon_number INTEGER,
    PRIMARY KEY (coupling_id, tram_id),
    CONSTRAINT unique_tram_in_one_coupling UNIQUE (tram_id),
    CONSTRAINT fk_coupling_tram
        FOREIGN KEY (tram_id)
        REFERENCES Trams(tram_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT check_wagon CHECK (wagon_number > 0)
);