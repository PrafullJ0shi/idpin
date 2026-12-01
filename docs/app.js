(function () {
  const $ = (id) => document.getElementById(id);
  let fixture = null;
  let pins = [];
  const YOU = { poster: "", handle: "demo", holder: true };

  function showError(msg) { $("error").textContent = msg || ""; }

  function render() {
    const board = $("board");
    board.replaceChildren();
    const list = pins.filter((p) => p.set !== false);
    if (!list.length) {
      const p = document.createElement("p");
      p.className = "muted";
      p.textContent = "No pins are set.";
      board.append(p);
      return;
    }
    list.forEach((p) => {
      const el = document.createElement("article");
      el.className = "pin";
      const h = document.createElement("p");
      h.className = "handle";
      h.textContent = p.handle ? p.handle : "unresolved";
      const t = document.createElement("p");
      t.textContent = p.text;
      const m = document.createElement("p");
      m.className = "meta";
      m.textContent = IdPin.formatTime(p.updatedAt) + (p.poster ? " · " + p.poster.slice(0, 6) + "…" + p.poster.slice(-4) : "");
      el.append(h, t, m);
      board.append(el);
    });
  }

  $("set").addEventListener("click", () => {
    showError("");
    try {
      pins = IdPin.setPin(pins, YOU.poster, $("text").value, Math.floor(Date.now() / 1000), YOU);
      render();
    } catch (err) { showError(err.message || String(err)); }
  });
  $("clear").addEventListener("click", () => {
    showError("");
    try {
      pins = IdPin.clearPin(pins, YOU.poster, YOU);
      $("text").value = "";
      render();
    } catch (err) { showError(err.message || String(err)); }
  });
  $("reset").addEventListener("click", () => {
    showError("");
    pins = (fixture.pins || []).map((p) => Object.assign({}, p));
    $("text").value = "";
    render();
  });

  fetch("data/pins.json")
    .then((r) => { if (!r.ok) throw new Error("HTTP " + r.status); return r.json(); })
    .then((data) => {
      fixture = data;
      YOU.poster = data.you.poster;
      YOU.handle = data.you.handle;
      pins = (data.pins || []).map((p) => Object.assign({}, p));
      render();
    })
    .catch((err) => showError("Could not load the sample board: " + err));
})();
