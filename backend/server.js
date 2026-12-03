
const express = require('express');
const { Pool } = require('pg');
const dotenv = require('dotenv');
const cors = require('cors');

dotenv.config();

const app = express();

//Middleware

app.use(cors());
app.use(express.json());

//Ligação à database

const pool = new Pool({
    host: process.env.DB_HOST || 'db',
    port: process.env.DB_PORT || 5432,
    database: process.env.DB_NAME || 'benchmarks',
    user: process.env.DB_USER || 'postgres',
    password: process.env.DB_PASSWORD || 'benchmark123'
});

// Testar ligação à database

app.get('/api/health', async (req, res) => {
    try {
        await pool.query('SELECT 1');

        res.json({
            status: 'Backend e database ligados'
        });

    } catch (error) {
        console.error('Erro de ligação:', error.message);

        res.status(500).json({
            error: 'Erro de ligação à base de dados'
        });
    }
});

// Mensagem para o backend
app.get('/', (req, res) => {
    res.json({
        status: 'OK',
        message: 'O Backend esta a correr'
    });
});

//Obter benchmarks por categoria
app.get('/api/benchmarks/:category', async (req, res) => {

    const category = req.params.category;

    try {

        const result = await pool.query(`
            SELECT
                bc.name AS category,
                bt.name AS benchmark,
                bm.name AS metric,
                bm.unit,
                e.name AS environment,
                be.execution_number,
                be.value
            FROM benchmark_execution be

            JOIN benchmark_metric bm
                ON be.metric_id = bm.id

            JOIN benchmark_type bt
                ON bm.benchmark_type_id = bt.id

            JOIN benchmark_category bc
                ON bt.category_id = bc.id

            JOIN environment e
                ON be.environment_id = e.id

            WHERE LOWER(bc.name) = LOWER($1)

            ORDER BY
                bt.id,
                bm.id,
                e.id,
                be.execution_number
        `, [category]);

        res.json(result.rows);

    } catch (error) {

        console.error('Erro na consulta:', error.message);

        res.status(500).json({
            error: 'Erro ao consultar os benchmarks'
        });
    }
});

//Iniciar servidor

const PORT = process.env.PORT || 3000;

app.listen(PORT, '0.0.0.0', () => {
    console.log(`Servidor iniciado na porta ${PORT}`);
});
