# 🌴 ARA 4426 · Organizador · Literatura brasileña

[![CI](https://github.com/allyxzs/ara4426/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4426/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4426/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4426/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4426/)

## Acerca de
Agente local-first y trilingüe para **Literatura brasileña** en el rol de **Organizador**. Organiza invitados, confirmaciones, mesas y responsabilidades.

- 🌴 Modernismo
- 🌴 Voces regionales
- 🌴 Autores contemporáneos
- 🌴 Círculo de lectura

## Captura
![ARA 4426 screenshot](docs/screenshot.png)

## Demostración
![ARA 4426 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: no reproduce textos protegidos más allá de citas breves que tú mismo añadas.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4426.cr` with specs in `spec/ara4426_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
