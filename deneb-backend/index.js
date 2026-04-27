const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');

const app = express();

app.use(cors());
app.use(express.json());

// 🔌 conexión MySQL
const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: '', 
  database: 'deneb'
});

// probar conexión
db.connect(err => {
  if (err) {
    console.log('Error de conexión:', err);
  } else {
    console.log('Conectado a MySQL');
  }
});


// 📌 GET todos los cuerpos
app.get('/bodies', (req, res) => {
  db.query('SELECT * FROM celestial_bodies', (err, results) => {
    if (err) return res.status(500).json(err);
    res.json(results);
  });
});


// GET por ID
app.get('/bodies/:id', (req, res) => {
  const { id } = req.params;

  db.query('SELECT * FROM celestial_bodies WHERE id = ?', [id], (err, results) => {
    if (err) return res.status(500).json(err);
    res.json(results[0]);
  });
});


//POST crear nuevo
app.post('/bodies', (req, res) => {
  const data = req.body;

  db.query('INSERT INTO celestial_bodies SET ?', data, (err, result) => {
    if (err) return res.status(500).json(err);

    res.json({
      message: 'Creado correctamente',
      id: result.insertId
    });
  });
});


// DELETE (opcional pero bueno para proyecto)
app.delete('/bodies/:id', (req, res) => {
  const { id } = req.params;

  db.query('DELETE FROM celestial_bodies WHERE id = ?', [id], (err) => {
    if (err) return res.status(500).json(err);

    res.json({ message: 'Eliminado' });
  });
});


app.listen(3000, () => {
  console.log('Servidor corriendo en http://localhost:3000');
});