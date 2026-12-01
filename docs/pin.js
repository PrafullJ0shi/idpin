(function (root, factory) {
  if (typeof module === "object" && module.exports) module.exports = factory();
  else root.IdPin = factory();
})(typeof globalThis !== "undefined" ? globalThis : this, function () {
  const MAX_BYTES = 256;

  function byteLength(text) {
    return new TextEncoder().encode(text).length;
  }

  function assertCanSet(holder, text) {
    if (!holder) throw new Error("Only an Agent ID holder may set a pin.");
    const n = byteLength(text);
    if (n === 0) throw new Error("The pin is empty.");
    if (n > MAX_BYTES) throw new Error("The pin is longer than 256 bytes.");
    return true;
  }

  function setPin(pins, poster, text, at, holder) {
    assertCanSet(holder, text);
    const next = pins.filter((p) => p.poster !== poster);
    next.push({ poster, handle: holder.handle || "", text, updatedAt: at, set: true });
    next.sort((a, b) => b.updatedAt - a.updatedAt);
    return next;
  }

  function clearPin(pins, poster, holder) {
    if (!holder) throw new Error("Only an Agent ID holder may clear a pin.");
    const found = pins.find((p) => p.poster === poster && p.set);
    if (!found) throw new Error("No pin is set.");
    return pins.filter((p) => p.poster !== poster);
  }

  function formatTime(ts) {
    const d = new Date(ts * 1000);
    return d.toISOString().replace("T", " ").replace(".000Z", " UTC");
  }

  return { MAX_BYTES, byteLength, assertCanSet, setPin, clearPin, formatTime };
});
