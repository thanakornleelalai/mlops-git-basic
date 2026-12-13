# D02 — Pipeline Dependencies, Stage Skipping and Parameters

**Goal:** Use the existing preprocess → train → evaluate pipeline to see how DVC reruns only what changed.

**Before starting:** Run B02 successfully first. In this mini-lab, all commands run from the **`3_dvc_lab/` (the DVC repository root)**.

## Before running — required commands

Complete B02 once (Git/DVC initialized and `dvc repro` successful), then:

```bash
cd ~/pias-mlops/3_dvc_lab
source ../.venv11/bin/activate
python -m pip install -r requirements-dvc.txt
```

Do not run `dvc add` on generated pipeline outputs; run `dvc repro` for those outputs. DVC metadata is tracked by Git; use a configured remote and `dvc push` only if your lab needs remote copies.

## Step 1 — Inspect the graph and the current metrics

```bash
dvc dag
dvc status
dvc metrics show
```

## Step 2 — Run twice: notice which stages are skipped

```bash
dvc repro
dvc repro
```

## Step 3 — Force training only; then force the full pipeline

```bash
dvc repro -f -s train
dvc repro -f
```

## Step 4 — Change `params.yaml`: `train.algorithm` from `logistic` to `forest` and then run

```bash
dvc repro
dvc params diff
dvc metrics show
```

## What to observe

After a training-parameter change, preprocessing should normally be skipped while training and evaluation may rerun. `dvc.lock` captures the resulting state.

## Reflection

Which DVC metadata tells the system that a parameter changed?

This lab uses the existing B02 `dvc.yaml`, `params.yaml`, and source scripts. No additional Python file is needed.

## Prevent Git/DVC output conflicts

Before `dvc repro`, run from the `3_dvc_lab/` (the DVC repository root):

```bash
python code/check_git_dvc_outputs.py
# When necessary, review the listed paths and run with --fix.
```

Only source datasets use `dvc add`; pipeline outputs are managed by `dvc repro`.
