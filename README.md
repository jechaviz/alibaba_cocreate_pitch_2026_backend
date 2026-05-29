# Accio Commerce Backend MVP

Small V CLI/backend slice for an AI commerce sourcing demo. It models product
catalog signals, supplier health, landed cost/unit economics, risk scoring,
90-day ROI scenarios, and a JSON evidence export.

## Commands

Run from this directory:

```powershell
v run . -- catalog
v run . -- unit-economics --product eco-pack-mailer
v run . -- risk --product cold-brew-filter-bottle
v run . -- roi --product modular-led-lamp
v run . -- evidence --out out\evidence.json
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
- `render.v`: JSON renderers.
- `data\sample_catalog.json`: sample fixture for demo context.
- `tests\mvp_test.v`: focused model and export tests.

No web UI files are included.
