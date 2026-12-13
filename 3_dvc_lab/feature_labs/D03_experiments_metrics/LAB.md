# D03 — Run Experiments and Compare Metrics without Editing Python

**Goal:** Try two algorithms as DVC experiments while keeping Python training code unchanged.

**Before starting:** Run B02 and make at least one Git commit containing `dvc.yaml`, `params.yaml`, scripts and `dvc.lock`. DVC experiments use a Git baseline.

## Before running — required commands

Complete B02 once (Git/DVC initialized and `dvc repro` successful), then:

```bash
cd ~/pias-mlops/3_dvc_lab
source ../.venv11/bin/activate
python -m pip install -r requirements-dvc.txt
```

Do not run `dvc add` on generated pipeline outputs; run `dvc repro` for those outputs. DVC metadata is tracked by Git; use a configured remote and `dvc push` only if your lab needs remote copies.

## Step 1 — Create two experiments with different parameter overrides

```bash
dvc exp run -S train.algorithm=logistic
dvc exp run -S train.algorithm=forest
```

## Step 2 — Compare tracked experiment parameters and metrics

```bash
dvc exp show
dvc metrics show
dvc exp list
```

## Step 3 — Restore/inspect your normal working pipeline; no automatic promotion

```bash
dvc status
git status --short
```

## What to observe

Two experiment entries should appear, with the same dataset and different training settings. DVC experiments do not create MLflow runs automatically.

## Reflection

How is a DVC experiment different from an MLflow run?

This lab uses the existing B02 `dvc.yaml`, `params.yaml`, and source scripts. No additional Python file is needed.
