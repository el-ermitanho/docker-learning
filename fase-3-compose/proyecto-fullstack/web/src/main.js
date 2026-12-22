document.querySelector("#titulo").textContent = "Mis notas";
const lista = document.querySelector("#lista");
const texto = document.querySelector("#texto");

async function cargar() {
  const notas = await (await fetch("/api/notas")).json();
  lista.replaceChildren(...notas.map((n) => {
    const li = document.createElement("li");
    li.textContent = n.texto;
    return li;
  }));
}

document.querySelector("#form").addEventListener("submit", async (e) => {
  e.preventDefault();
  await fetch("/api/notas", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ texto: texto.value }),
  });
  texto.value = "";
  cargar();
});

cargar();
