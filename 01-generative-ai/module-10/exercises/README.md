
# Module 10 — Optimizer Bake-off

Exercise comparing common optimizers (SGD, Adam, RMSprop) on a small CNN trained on Fashion-MNIST, using train/validation/test splits.

## Contents

- `optimizer-bakeoff-starter.ipynb` — starter notebook with sections to complete (data transforms, model, training loop, optimizer comparison).
- `requirements.txt` — dependencies: `torch`, `torchvision`, `numpy`, `matplotlib`.

## Jupyter kernel setup (per-folder venv with uv)

```bash
cd /path/to/folder
uv venv                      # creates .venv
uv pip install ipykernel     # add jupyter too if you want the server itself here
uv run python -m ipykernel install --user --name=<folder-name> --display-name="Python (<folder-name>)"
```

Repeat in each folder with a unique `--name`/`--display-name`. Then run one Jupyter server from anywhere and pick the right kernel per notebook.

## Starting the notebook

```bash
cd /path/to/folder
uv pip install -r requirements.txt   # install torch, torchvision, numpy, matplotlib
uv run jupyter lab                   # or: uv run jupyter notebook
```

Then open `optimizer-bakeoff-starter.ipynb` and select the registered kernel for this folder (see setup above) before running cells.

## Uninstalling

Remove the registered kernel (so it stops showing up in Jupyter's kernel picker):

```bash
jupyter kernelspec list          # see registered kernels and their names
jupyter kernelspec remove <kernel-name>
```

Uninstall the `ipykernel` package from the venv:

```bash
uv pip uninstall ipykernel
```
