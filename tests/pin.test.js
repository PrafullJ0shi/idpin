const test = require("node:test");
const assert = require("node:assert/strict");
const P = require("../docs/pin.js");

const holder = { handle: "demo" };
const poster = "0xA11CE";

test("a holder can set a pin of up to 256 bytes", () => {
  const pins = P.setPin([], poster, "on duty", 100, holder);
  assert.equal(pins.length, 1);
  assert.equal(pins[0].text, "on duty");
  assert.doesNotThrow(() => P.assertCanSet(holder, "b".repeat(256)));
});

test("non-holders, empty pins and over-long pins are rejected", () => {
  assert.throws(() => P.setPin([], poster, "x", 1, null), /holder/);
  assert.throws(() => P.setPin([], poster, "", 1, holder), /empty/);
  assert.throws(() => P.setPin([], poster, "b".repeat(257), 1, holder), /256/);
});

test("an update replaces the line, and clear removes it", () => {
  let pins = P.setPin([], poster, "one", 1, holder);
  pins = P.setPin(pins, poster, "two", 2, holder);
  assert.equal(pins.length, 1);
  assert.equal(pins[0].text, "two");
  pins = P.clearPin(pins, poster, holder);
  assert.equal(pins.length, 0);
  assert.throws(() => P.clearPin(pins, poster, holder), /No pin/);
});
