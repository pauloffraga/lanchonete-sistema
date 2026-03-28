const express = require('express');
const cors = require('cors');
const pool = require('./db');

const app = express();
app.use(cors());
app.use(express.json());

const PORT = 3000;

// CLIENTES

app.get('/clientes', async (req, res) => {
  const result = await pool.query('SELECT * FROM clientes');
  res.json(result.rows);
});

app.post('/clientes', async (req, res) => {
  const { nome, telefone } = req.body;
  const result = await pool.query(
    'INSERT INTO clientes (nome, telefone) VALUES ($1, $2) RETURNING *',
    [nome, telefone]
  );
  res.json(result.rows[0]);
});


// PRODUTOS

app.get('/produtos', async (req, res) => {
  const result = await pool.query('SELECT * FROM produtos');
  res.json(result.rows);
});

// PEDIDOS

app.post('/pedidos', async (req, res) => {
  const { cliente_id, itens } = req.body;

  const pedido = await pool.query(
    'INSERT INTO pedidos (cliente_id) VALUES ($1) RETURNING *',
    [cliente_id]
  );

  const pedidoId = pedido.rows[0].id;

  for (let item of itens) {
    await pool.query(
      `INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
       VALUES ($1, $2, $3, $4)`,
      [pedidoId, item.produto_id, item.quantidade, item.preco]
    );
  }

  res.json({ mensagem: 'Pedido criado com sucesso!' });
});


// LISTAR PEDIDOS

app.get('/pedidos', async (req, res) => {
  const result = await pool.query(`
    SELECT pedidos.id, clientes.nome, pedidos.data_pedido
    FROM pedidos
    JOIN clientes ON pedidos.cliente_id = clientes.id
  `);

  res.json(result.rows);
});

app.listen(PORT, () => {
  console.log(`Servidor rodando na porta ${PORT}`);
});