import { readFileSync } from "node:fs";
const html = readFileSync(new URL("../index.html", import.meta.url), "utf8");
const cr = readFileSync(new URL("../src/ara5899.cr", import.meta.url), "utf8");
const checks = [
  ["title", html.includes("ARA 5899")],
  ["english", html.includes('"en"')], ["portuguese", html.includes('"pt"')], ["spanish", html.includes('"es"')],
  ["language selector", html.includes("id=lang")], ["local storage", html.includes("localStorage")],
  ["sun safety en", html.includes("certified") || cr.includes("certified")],
  ["crystal module", cr.includes("module Ara5899")], ["crystal ideas", cr.includes("IDEAS")],
  ["crystal moon math", cr.includes("moon_illumination")],
  ["catalog first agent", html.includes("ara5800")],
  ["catalog last agent", html.includes("ara5898")],
  ["search input", html.includes("id=q")],
  ["theme filter", html.includes("id=theme")],
  ["role filter", html.includes("id=role")],
];
let fail = 0;
for (const [name, ok] of checks) { console.log((ok ? "ok" : "FAIL") + " - " + name); if (!ok) fail++; }
if (fail) process.exit(1);
console.log("ARA 5899: all checks passed");
