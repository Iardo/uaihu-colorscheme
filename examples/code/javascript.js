// comment
/** JSDoc comment @param {string} name */
import fs, { readFile as read } from "node:fs";
import * as path from "path";

const MAX_COUNT = 10;

class Animal extends EventTarget {
  static #registry = new Map();
  #secret = 42;
  name;

  constructor(name, age = 0) {
    super();
    this.name = name;
    this.age = age;
  }

  get label() {
    return `${this.name} (${this.age})`;
  }

  static async create(name, ...rest) {
    const instance = new Animal(name);
    Animal.#registry.set(name, instance);
    return instance;
  }

  *[Symbol.iterator]() {
    yield this.name;
  }
}

const square = (value) => value * value;
const regex = /^abc|def[A-Z]$/gim;
const object = { key: "value", [`computed_${MAX_COUNT}`]: 1, square, nested: { a: [1, 2.5, 0xff, 1e3, 10n] } };
const { key, nested: { a: [first, ...others] } } = object;

async function main(param) {
  let result = null;
  var legacy = undefined;

  try {
    result = await fetch(`https://example.com/${param}?q=${encodeURIComponent("a b")}`);
    for (const item of others) if (item > 2) continue;
    for (const index in object) console.log(index);
  } catch (err) {
    throw new TypeError(err?.message ?? "unknown", { cause: err });
  } finally {
    console.log(typeof result, void 0, NaN, Infinity);
  }

  switch (first) {
    case 1:
      break;
    default:
      return result?.ok && !legacy ? "yes" : 'no';
  }

  do { result = null; } while (result);
  label: while (true) { break label; }
  debugger;
}

export default main;
export { Animal, square };
