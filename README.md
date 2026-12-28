# 🌌 ARA 5899 · Night Atlas

[![CI](https://github.com/allyxzs/ara5899/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5899/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5899/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5899/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5899/)

## About
A local-first, trilingual night sky agent for **Night Atlas** in the **Night Atlas** role. **Function:** Trilingual catalog of the 99 agents of the 58xx Night Sky family, with search (including by code) and theme/role filters.. Curate selections with criteria, personal rankings and local notes.

- 🌌 Search the catalog by name or code
- 🌌 Filter by theme
- 🌌 Filter by role
- 🌌 Open an agent page

## Screenshot
![ARA 5899 screenshot](docs/screenshot.png)

## Demo
![ARA 5899 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy, safety & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Sky safety: never look directly at the Sun; solar viewing only with a certified solar filter. Educational tool, not a substitute for official forecasts or observatory guidance.

## Development
Crystal is the primary language: the tested core lives in `src/ara5899.cr` with specs in `spec/ara5899_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
