CREATE TABLE Trams (
    tram_id        SERIAL PRIMARY KEY,
    depot_number   INT NOT NULL CHECK (depot_number > 0),
    model          TEXT NOT NULL,
    year_built     INT NOT NULL CHECK (year_built BETWEEN 1900 AND 2100),
    overhaul_date  DATE,
    total_seats    INT NOT NULL CHECK (total_seats >= 0),
    seated_places  INT NOT NULL CHECK (seated_places >= 0),
    length_m       NUMERIC(4,2) NOT NULL CHECK (length_m > 0),
    bogies_count   INT NOT NULL CHECK (bogies_count > 0),
    sections_count INT NOT NULL CHECK (sections_count > 0)
);

CREATE TABLE Coupling_composition (
    coupling_id  INT NOT NULL CHECK (coupling_id > 0),
    tram_id      INT NOT NULL,
    lead_tram_id INT,
    wagon_number INT NOT NULL CHECK (wagon_number > 0),
    PRIMARY KEY (coupling_id, tram_id),
    FOREIGN KEY (tram_id) REFERENCES Trams(tram_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (lead_tram_id) REFERENCES Trams(tram_id)
        ON UPDATE CASCADE ON DELETE SET NULL
);