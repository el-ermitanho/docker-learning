const express = require("express");
const os = require("os");

const app = express();
const port = process.env.PORT || 3000;
const nombre = process.env.NOMBRE || "mundo";

app.get("/", (req, res) => {
  res.json({ mensaje: `Buenas ${nombre}`, contenedor: os.hostname() });
});

const server = app.listen(port, () => console.log(`Escuchando en ${port}`));

// docker stop envía SIGTERM: cerramos de forma ordenada
process.on("SIGTERM", () => server.close(() => process.exit(0)));
