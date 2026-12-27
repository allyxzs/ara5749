# Personal Digital Libraries Curator · ARA 5749

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5749/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5749/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Personal Digital Libraries Curator logo">

**personal digital libraries curator with annotated selection, criteria, personal rankings and local recommendations.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

personal digital libraries curator with annotated selection, criteria, personal rankings and local recommendations. The demo is offline and deterministic: same input, same output, every time.

- Rank by the archive you actually have: items you hold, dates and notes on this device beat any global top-ten list, and private names stay private.
- A personal digital library earns its shelf with metadata: author, year, where the file lives, and a reading note in your own words.
- Progress is information, not pressure: a slower archive week is data for the plan, and care with fragile originals comes before speed to the deadline.
- Everything stays on this device: export a local JSON backup you control; nothing about your archive, names, dates or you is sent anywhere.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:57490> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Entries to rank (personal digital library shelves)** = `48.0`
- **Already ranked** = `12.0`
- **Ranked per week** = `2.0`
- **Weeks of curation** = `10.0`

Outputs:

- **Still to rank**: `36.0`
- **Needed per week**: `3.6`
- **Projected ranked**: `32.0`
- **Progress so far (%)**: `25.0`

```console
$ ./bin/ara5749 demo
Personal Digital Libraries Curator
{"agent": "ara5749", "name": "Personal Digital Libraries Curator", "inputs": [48.0, 12.0, 2.0, 10.0], "result": [36.0, 3.6, 32.0, 25.0]}
$ ./bin/ara5749 calculate 48.0 12.0 2.0 10.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara5749","port":57490}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your archive, names and notes never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device. Personal and family archives stay only on this device: names, dates, scans and notes are never uploaded. Share only what is yours to share, with consent from living people named. A personal digital library earns its shelf with metadata: author, year, where the file lives, and a reading note in your own words.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (57xx · Memory, Archives & Digital Preservation).
