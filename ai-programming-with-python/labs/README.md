# AI Programming with Python Labs

This repository contains lab exercises for AI programming with Python.

## Prerequisites

Install [Miniconda](https://docs.conda.io/projects/miniconda/en/latest/) or [Anaconda](https://www.anaconda.com/download) before continuing.

Confirm that Conda is available:

```bash
conda --version
```

## Create the Conda environment

From the project directory, create an environment with Python 3.11:

```bash
conda create --name ai-programming-labs python=3.11
```

Activate the environment:

```bash
conda activate ai-programming-labs
```

## Install Jupyter

Make sure the Conda environment is active:

```bash
conda activate ai-programming-labs
```

Install Jupyter Notebook:

```bash
conda install notebook
```

Alternatively, install JupyterLab for a more modern interface:

```bash
conda install jupyterlab
```

If the project includes a `requirements.txt` file, install its dependencies with:

```bash
python -m pip install -r requirements.txt
```

## Start Jupyter Notebook

With the Conda environment activated, start Jupyter Notebook from the project directory:

```bash
jupyter notebook
```

Jupyter will open in your default web browser. You can then create a new notebook or open an existing `.ipynb` file.

If you installed JupyterLab, launch it with:

```bash
jupyter lab
```

## Notebooks

| Notebook | Description |
|----------|-------------|
| [`pytorch/sample_pytorch.ipynb`](pytorch/sample_pytorch.ipynb) | Beginner introduction to PyTorch: tensors, the sigmoid activation, a single neuron, a two-layer forward pass built by hand, and converting between PyTorch tensors and NumPy arrays. Includes explanations, formulas and commented code. |

The PyTorch notebook needs PyTorch and NumPy installed in the active environment:

```bash
python -m pip install torch numpy
```

## Using the environment

Activate the environment whenever you work on the labs:

```bash
conda activate ai-programming-labs
```

When you are finished, deactivate it:

```bash
conda deactivate
```

To remove the environment completely:

```bash
conda env remove --name ai-programming-labs
```
