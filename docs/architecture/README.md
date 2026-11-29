# Architecture diagrams

Put the main diagram here as `architecture.png`, with its editable source next to it.

## Options

| Tool | When to use | Source file |
|---|---|---|
| [Excalidraw](https://excalidraw.com) | Hand-drawn look, fastest | `architecture.excalidraw` |
| [draw.io / diagrams.net](https://app.diagrams.net) | Official cloud icon sets (AWS, GCP) | `architecture.drawio` |
| [`diagrams`](https://diagrams.mingrammer.com) (Python) | Diagrams-as-code, versioned with the repo | `architecture.py` |
| Mermaid | Simple flows that GitHub renders inline | inline in Markdown |

## Checklist for a good diagram

- [ ] Reads left → right: sources → ingest → storage → processing → serving
- [ ] Every arrow labeled with what flows (e.g. "CDC events, Avro", "Parquet, daily")
- [ ] Storage layers visible (bronze / silver / gold)
- [ ] Orchestration and data quality shown as cross-cutting concerns
- [ ] Data volumes noted where they matter (e.g. "69M edges / 12 GB")
- [ ] Exported at 2× resolution, light background, readable on a phone
