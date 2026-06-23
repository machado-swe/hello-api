const express = require('express');

const app = express();
const PORT = 3000;

app.get('/', (req, res) => {
  res.send('Hello World! Yes! You Due It!');
});

app.get('/api', (req, res) => {
  res.json({ message: 'Hello API! KKK' });
});

app.listen(PORT, () => {
  console.log(`Servidor rodando em http://localhost:${PORT}`);
});