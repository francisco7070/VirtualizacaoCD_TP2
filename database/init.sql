CREATE TABLE IF NOT EXISTS benchmarks (
    id SERIAL PRIMARY KEY,
    ambiente VARCHAR(50) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    ferramenta VARCHAR(50) NOT NULL,
    metrica VARCHAR(100) NOT NULL,
    valor NUMERIC(12, 2) NOT NULL,
    unidade VARCHAR(30) NOT NULL,
    custo_real_eur NUMERIC(10, 2),
    custo_mensal_continuo_eur NUMERIC(10, 2),
    notas TEXT
);

COPY benchmarks (ambiente, categoria, ferramenta, metrica, valor, unidade, custo_real_eur, custo_mensal_continuo_eur, notas)
FROM '/docker-entrypoint-initdb.d/benchmarks_docker.csv'
DELIMITER ','
CSV HEADER;
