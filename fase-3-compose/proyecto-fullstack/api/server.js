const express = require("express");
const { Pool } = require("pg");

const app = express();
app.use(express.json());

const metricas = require("prom-client");
metricas.collectDefaultMetrics();
const peticiones = new metricas.Counter({ name: "notas_peticiones_total", help: "Peticiones recibidas", labelNames: ["metodo", "codigo"] });
app.get("/metrics", async (req, res) => res.type(metricas.register.contentType).send(await metricas.register.metrics()));
app.use((req, res, next) => {
  res.on("finish", () => peticiones.inc({ metodo: req.method, codigo: res.statusCode }));
  next();
});

// Pool lee PGHOST, PGUSER, PGPASSWORD y PGDATABASE del entorno
const { readFileSync } = require("fs");
const password = readFileSync(process.env.PGPASSWORD_FILE, "utf8").trim();
const pool = new Pool({ password, connectionTimeoutMillis: 3000 });
pool.on("error", (e) => console.error("Conexión perdida:", e.message));

app.get("/notas", async (req, res) => {
  const { rows } = await pool.query("SELECT * FROM notas ORDER BY id");
  res.json(rows);
});

app.post("/notas", async (req, res) => {
  const { rows } = await pool.query(
    "INSERT INTO notas (texto) VALUES ($1) RETURNING *",
    [req.body.texto]
  );
  res.status(201).json(rows[0]);
});

app.use((err, req, res, next) => {
  console.error(err.message);
  res.status(500).json({ error: "Algo falló, revisa docker logs" });
});

const server = app.listen(3000, () => console.log("Escuchando en 3000"));
process.on("SIGTERM", () => server.close(() => process.exit(0)));
