CREATE TABLE tenis (
  id INTEGER PRIMARY KEY,
  marca TEXT,            -- brand
  modelo TEXT,           -- model
  km_total_strava REAL   -- total km recorded on Strava
);

CREATE TABLE atividades (
  id INTEGER PRIMARY KEY,
  data TEXT,             -- date, YYYY-MM-DD
  hora TEXT,             -- start time, HH:MM
  dia_semana TEXT,       -- weekday, in Portuguese
  tipo TEXT,             -- Corrida, Caminhada, Treino, Pedal, Forca, Futebol
  nome TEXT,             -- activity title
  cidade TEXT,
  distancia_km REAL,
  tempo_mov_min REAL,    -- moving time, minutes
  tempo_total_min REAL,  -- elapsed time, minutes
  subida_m REAL,         -- elevation gain, meters
  esforco_relativo INTEGER,
  calorias INTEGER,
  cadencia REAL,
  kudos INTEGER,
  recordes INTEGER,      -- personal records set
  prova INTEGER,         -- 1 = race
  esteira INTEGER,       -- 1 = treadmill
  tenis_id INTEGER REFERENCES tenis(id)
);

CREATE TABLE clima (
  atividade_id INTEGER PRIMARY KEY REFERENCES atividades(id),
  condicao TEXT,         -- weather condition
  temperatura_c REAL,
  sensacao_c REAL,       -- feels like
  vento_kmh REAL,
  umidade_pct INTEGER
);
