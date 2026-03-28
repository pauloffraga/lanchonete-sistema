const { Pool } = require('pg');

const pool = new Pool({
  user: 'postgres',
  host: 'localhost',
  database: 'db_lanchonete',
  password: '1983',
  port: 5432,
});

module.exports = pool;