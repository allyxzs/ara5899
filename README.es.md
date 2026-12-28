# 🌌 ARA 5899 · Night Atlas

[![CI](https://github.com/allyxzs/ara5899/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5899/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5899/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5899/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5899/)

## Acerca de
Agente local-first y trilingüe de cielo nocturno para **Night Atlas** en el rol de **Night Atlas**. **Función:** Catálogo trilingüe de los 99 agentes de la familia 58xx Cielo Nocturno, con búsqueda (incluso por código) y filtros por tema y rol.. Cura selecciones con criterios, rankings personales y notas locales.

- 🌌 Buscar en el catálogo por nombre o código
- 🌌 Filtrar por tema
- 🌌 Filtrar por rol
- 🌌 Abrir la página de un agente

## Captura
![ARA 5899 screenshot](docs/screenshot.png)

## Demostración
![ARA 5899 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad, seguridad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Seguridad del cielo: nunca mires directo al Sol; observación solar solo con filtro solar certificado. Herramienta educativa, sin sustituir pronósticos oficiales ni orientación de observatorios.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5899.cr` with specs in `spec/ara5899_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
