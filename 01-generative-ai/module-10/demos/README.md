# Module 10 Demo — Comparing PyTorch Optimizers

This repo contains a Jupyter notebook (`gen_ai_module_10_demo_comparing_pytorch_optimizers.ipynb`)
that trains a model with different PyTorch optimizers and compares their behavior.

## What the notebook does

- Loads the MNIST dataset (downloaded into `./data`) and splits it into train,
  validation, and test sets.
- Defines a simple two-layer MLP (`SimpleMLP`) for digit classification.
- Trains a fresh copy of the model for a few epochs with each optimizer
  (SGD with momentum, and Adam), tracking loss/accuracy per epoch.
- Plots validation accuracy curves to compare the optimizers side by side.
- Picks the best-performing optimizer by validation accuracy, retrains the
  model with it, and reports final test-set performance.

## Dependencies

Declared in `requirements.txt`:

- `torch`
- `torchvision`
- `numpy`
- `matplotlib`
- `jupyter`

## Setup

### 1. Install [uv](https://docs.astral.sh/uv/)

```bash
brew install uv
```

### 2. Create the virtual environment

```bash
uv venv .venv
```

### 3. Install the dependencies into `.venv`

```bash
uv pip install -r requirements.txt --python .venv/bin/python
```

> **Note for external/exFAT drives:** if this project lives on an exFAT-formatted
> external drive (e.g. a USB SSD), `uv pip install` may fail with errors like
> `RECORD file doesn't match wheel contents` for packages that ship extra data
> files (`sympy`, `ipython`, `ipykernel`, `nbconvert`, etc.). This happens because
> macOS writes hidden `._*` AppleDouble sidecar files on exFAT, which trips up
> uv's post-install verification. It is a filesystem limitation, not a project
> issue. If you hit it, fall back to the venv's own pip, which tolerates these
> sidecar files:
>
> ```bash
> .venv/bin/python -m pip install -r requirements.txt
> ```
>
> On a standard APFS/ext4/NTFS volume, `uv pip install` works without this issue.

### 4. Activate the environment

```bash
source .venv/bin/activate
```

### 5. Launch Jupyter

```bash
jupyter notebook gen_ai_module_10_demo_comparing_pytorch_optimizers.ipynb
```
```
.venv/bin/python -m ipykernel install --user --name=demos-venv --display-name="Python 3.12 (demos .venv)"
```