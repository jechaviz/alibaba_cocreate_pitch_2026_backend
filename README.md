# Accio Commerce Backend MVP

Small V CLI/backend slice for an AI commerce sourcing demo. It models product
catalog signals, supplier health, landed cost/unit economics, risk scoring,
90-day ROI scenarios, competition-aware moat scoring, and JSON evidence exports.

## Commands

Run from this directory:

```powershell
v run . -- catalog
v run . -- unit-economics --product eco-pack-mailer
v run . -- risk --product cold-brew-filter-bottle
v run . -- roi --product modular-led-lamp
v run . -- evidence --out out\evidence.json
v run . -- competitive-edge --out out\competitive_edge.json
v run . -- moat
```

Build and test:

```powershell
v fmt -w .
v test .
v -o bin\accio_backend.exe .
```

The CLI supports:

```powershell
--product <id>        # filter any command to one product
--out <path>          # write JSON to disk
--currency USD        # label generated unit economics
--generated-at <iso>  # deterministic evidence timestamp
--profile sample      # config profile label
```

## Structure

- `main.v`: thin command dispatcher and file output.
- `alibaba_cocreate_pitch_2026\types.v`: domain contracts plus catalog source interface.
- `sample_data.v`: deterministic sample catalog used by the CLI.
- `economics.v`: landed-cost and unit-economics calculations.
- `risk.v`: weighted supplier/catalog risk model.
- `roi.v`: conservative/base/aggressive 90-day scenarios.
- `evidence.v`: aggregate export builder and summary.
- `competitive.v`: alternative-model scoring for spreadsheet, search-only,
  generic-agent, ecommerce-research, and Accio Work workflows.
- `render.v`: JSON renderers.
- `competitive_render.v`: competitive-edge JSON renderer.
- `data\sample_catalog.json`: sample fixture for demo context.
- `tests\mvp_test.v`: focused model and export tests.

## Competitive Edge Output

`competitive-edge` and the shorter `moat` alias emit the same deterministic JSON
showing weighted scores across six buyer dimensions:

- decision quality
- landed-cost depth
- supplier evidence
- Accio workflow fit
- auditability
- time-to-buy-plan

The modeled alternatives are spreadsheet sourcing, search-only tools, generic AI
agents, ecommerce product research tools, and the Accio Work buy-plan copilot.

No web UI files are included.
