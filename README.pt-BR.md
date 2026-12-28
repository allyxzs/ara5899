# 🌌 ARA 5899 · Night Atlas

[![CI](https://github.com/allyxzs/ara5899/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5899/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5899/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5899/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5899/)

## Sobre
Agent local-first e trilíngue de céu noturno para **Night Atlas** no papel de **Night Atlas**. **Função:** Catálogo trilíngue dos 99 agentes da família 58xx Céu Noturno, com busca (inclusive por código) e filtros por tema e papel.. Cure seleções com critérios, rankings pessoais e anotações locais.

- 🌌 Buscar no catálogo por nome ou código
- 🌌 Filtrar por tema
- 🌌 Filtrar por papel
- 🌌 Abrir a página de um agent

## Print
![ARA 5899 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5899 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade, segurança e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Segurança do céu: nunca olhe direto para o Sol; observação solar apenas com filtro solar certificado. Ferramenta educativa, sem substituir previsões oficiais nem orientação de observatórios.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5899.cr` with specs in `spec/ara5899_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
