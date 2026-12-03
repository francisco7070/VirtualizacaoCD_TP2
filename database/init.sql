
-- ==================================================
-- 1. CRIAR TABELA DE CATEGORIAS
-- ==================================================

CREATE TABLE benchmark_category (
    id SERIAL PRIMARY KEY,
    name VARCHAR(16) NOT NULL UNIQUE
);


-- ==================================================
-- 2. CRIAR TABELA DE TIPOS DE BENCHMARK
-- ==================================================

CREATE TABLE benchmark_type (
    id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL
        REFERENCES benchmark_category(id),
    name VARCHAR(32) NOT NULL UNIQUE
);


-- ==================================================
-- 3. CRIAR TABELA DE AMBIENTES
-- ==================================================

CREATE TABLE environment (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);


-- ==================================================
-- 4. CRIAR TABELA DE MÉTRICAS
-- ==================================================

CREATE TABLE benchmark_metric (
    id SERIAL PRIMARY KEY,
    benchmark_type_id INTEGER NOT NULL
        REFERENCES benchmark_type(id),
    name VARCHAR(100) NOT NULL,
    unit VARCHAR(50) NOT NULL,

    UNIQUE (benchmark_type_id, name)
);


-- ==================================================
-- 5. CRIAR TABELA DE EXECUÇÕES
-- ==================================================

CREATE TABLE benchmark_execution (
    id SERIAL PRIMARY KEY,
    metric_id INTEGER NOT NULL
        REFERENCES benchmark_metric(id),
    environment_id INTEGER NOT NULL
        REFERENCES environment(id),
    execution_number INTEGER NOT NULL,
    value NUMERIC NOT NULL,

    UNIQUE (metric_id, environment_id, execution_number)
);


-- ==================================================
-- 6. INSERIR CATEGORIAS
-- ==================================================

INSERT INTO benchmark_category (id, name) VALUES
(1, 'CPU'),
(2, 'RAM'),
(3, 'IO'),
(4, 'Network');


-- ==================================================
-- 7. INSERIR TIPOS DE BENCHMARK
-- ==================================================

INSERT INTO benchmark_type (id, category_id, name) VALUES
(1, 1, 'CPU_1Thread'),
(2, 1, 'CPU_2Thread'),
(3, 2, 'RAM_Leitura'),
(4, 2, 'RAM_Escrita'),
(5, 3, 'IO_Leitura'),
(6, 3, 'IO_Escrita'),
(7, 4, 'Rede_TCP'),
(8, 4, 'Rede_UDP');


-- ==================================================
-- 8. INSERIR AMBIENTES
-- ==================================================

INSERT INTO environment (id, name) VALUES
(1, 'Host'),
(2, 'Guest T2'),
(3, 'Guest T1'),
(4, 'Host -> Guest T2'),
(5, 'Host -> Guest T1'),
(6, 'VM1 -> VM2 T2'),
(7, 'VM1 -> VM2 T1');


-- ==================================================
-- 9. INSERIR MÉTRICAS
-- ==================================================

INSERT INTO benchmark_metric
    (id, benchmark_type_id, name, unit)
VALUES
(1, 1, 'Events', 'events/s'),
(2, 2, 'Events', 'events/s'),
(3, 3, 'Bandwidth', 'MiB/s'),
(4, 4, 'Bandwidth', 'MiB/s'),
(5, 5, 'Bandwidth', 'MiB/s'),
(6, 5, 'Operations', 'operations/s'),
(7, 6, 'Bandwidth', 'MiB/s'),
(8, 6, 'Operations', 'operations/s'),
(9, 7, 'Bandwidth', 'Gbits/s'),
(10, 8, 'Latency', 'ms');


-- ==================================================
-- 10. ATUALIZAR SEQUÊNCIAS DOS IDs
-- ==================================================

SELECT setval(
    pg_get_serial_sequence('benchmark_category', 'id'),
    (SELECT MAX(id) FROM benchmark_category)
);

SELECT setval(
    pg_get_serial_sequence('benchmark_type', 'id'),
    (SELECT MAX(id) FROM benchmark_type)
);

SELECT setval(
    pg_get_serial_sequence('environment', 'id'),
    (SELECT MAX(id) FROM environment)
);

SELECT setval(
    pg_get_serial_sequence('benchmark_metric', 'id'),
    (SELECT MAX(id) FROM benchmark_metric)
);
