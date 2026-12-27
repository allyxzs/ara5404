# 🪁 ARA 5404 · Curador · Juegos al Aire Libre

[![CI](https://github.com/allyxzs/ara5404/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5404/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5404/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5404/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5404/)

## Acerca de
Agente local-first y trilingüe para **Juegos al Aire Libre** en el rol de **Curador**. Explora tradiciones, etiqueta e ideas económicas.

- 🪁 Fundamentos de juegos al aire libre
- 🪁 Plan semanal de juegos al aire libre
- 🪁 Lista de verificación de juegos al aire libre
- 🪁 Notas de juegos al aire libre

## Captura
![ARA 5404 screenshot](docs/screenshot.png)

## Demostración
![ARA 5404 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Ningún dato de niños sale de este dispositivo; contenido educativo según seguridad infantil.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5404.cr` with specs in `spec/ara5404_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
