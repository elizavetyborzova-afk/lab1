-- Лабораторная работа 1, вариант 33: трамвайное депо (tram_depo)
-- База данных: PostgreSQL (pgAdmin 4)

CREATE TABLE Trams (
    tram_id SERIAL PRIMARY KEY,                          -- автоинкремент (SERIAL)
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
    tram_id INTEGER PRIMARY KEY,                         -- один трамвай только в одной сцепке
    coupling_id INTEGER NOT NULL,                        -- номер сцепки
    is_lead BOOLEAN NOT NULL DEFAULT false,              -- флаг ведущего трамвая
    wagon_number INTEGER,
    CONSTRAINT fk_coupling_tram
        FOREIGN KEY (tram_id)
        REFERENCES Trams(tram_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT check_wagon CHECK (wagon_number > 0)
);
