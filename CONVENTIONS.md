# Portfolio Conventions

One set of rules for every repository in this portfolio. Consistency signals engineering maturity.

## 1. Repository naming

| Rule | Example |
|---|---|
| lowercase, kebab-case | `graph-intelligence-platform` |
| name the **system**, not the tool | ✅ `streaming-lakehouse` ❌ `kafka-flink-project` |
| no `test`, `demo`, `my-`, `final`, `new` | ❌ `my-final-project-v2` |
| 2–4 words | `data-engineering-handbook` |

Every repo has: a description (one line), a website link, and 5–8 **topics** (e.g. `data-engineering`, `apache-spark`, `graph-algorithms`, `neo4j`, `lakehouse`).

## 2. Visibility

- **Private** until the README has a diagram, results, and run instructions.
- **Public** only when a stranger could understand it in 60 seconds.
- Practice / coursework repos (e.g. DSA exercises) stay private or are archived.

## 3. Branches & commits

- `main` is always runnable. Work on short-lived branches: `feat/scc-spark`, `fix/null-edge-ids`, `docs/benchmarks`.
- [Conventional Commits](https://www.conventionalcommits.org/):

  ```
  feat(scc): add distributed SCC via GraphFrames
  fix(ingest): drop self-loops before dedup
  perf(spark): repartition by src id to cut shuffle 40%
  docs(adr): record choice of Iceberg over Delta
  test(recsys): add precision@k evaluation tests
  chore(ci): cache pip dependencies
  ```

- Commit small and often. A steady commit history looks far better than one giant upload.
- Tag milestones: `v0.1.0` (MVP), `v1.0.0` (portfolio-ready).

## 4. Python code

- Python 3.11, formatted and linted with **ruff** (enforced by pre-commit + CI).
- Package code under `src/<package_name>/`; no logic in notebooks. Notebooks (if any) live in `notebooks/` and only *explore* or *visualize*.
- Configuration via environment variables / `.env` (never committed). Commit `.env.example` instead.
- Type hints on public functions. Docstrings explain *why*, not *what*.

## 5. Data naming

| Object | Convention | Example |
|---|---|---|
| Lake layers | `bronze` (raw) → `silver` (clean) → `gold` (business-ready) | `s3://lake/silver/edges/` |
| Tables | `snake_case`, plural nouns, layer prefix in schema | `silver.edges`, `gold.user_recommendations` |
| Columns | `snake_case`; ids end `_id`; timestamps end `_at` (UTC); booleans start `is_`/`has_` | `src_node_id`, `ingested_at`, `is_active` |
| Partitions | by date or a high-cardinality bucket | `event_date=2026-12-01/` |
| Files | Parquet (or Iceberg) for anything > a few MB; never CSV in silver/gold | |

## 6. Documentation

- **README** follows the template order: pitch → diagram → results → problem → architecture → trade-offs → run → scaling → lessons.
- **ADRs** (`docs/adr/NNNN-title.md`) for every decision a reviewer might question.
- **Diagrams**: keep the source next to the PNG (`.drawio`, `.excalidraw`, or diagrams-as-code `.py`). Export at 2× resolution.
- **Images**: `images/<what>-<nn>.png`, e.g. `images/scc-size-distribution-01.png`. Every image in the README has a caption.

## 7. Never commit

Secrets, `.env`, credentials, raw datasets, model binaries, large outputs. Document how to *get* data in `data/README.md` instead.

## 8. Writing pipeline

Each project produces: repo → 1–3 Substack articles → a project page on the website → a LinkedIn post. Link all four to each other.
