# ai-masters

Coursework for a Master of Science in Artificial Intelligence. Notebooks and exercises are grouped by course, then by module.

## Layout

| Path | Contents |
| --- | --- |
| `01-generative-ai/module-10` | Comparing PyTorch optimizers on MNIST, and an optimizer bake-off on Fashion-MNIST |
| `01-generative-ai/module-12` | Generating text one token at a time |
| `01-generative-ai/module-16` | Parameter-efficient fine-tuning (PEFT) and supervised fine-tuning (SFT) |
| `02-generative-ai/module-05` | LLM inference parameters (temperature, top-p, penalties) |
| `03-generative-ai/module-02` | Pydantic AI demo, plus sample images and audio |
| `03-generative-ai/module-07` | Vision preprocessing |
| `scripts/clean-macos.sh` | Removes macOS metadata (`.DS_Store`, `._*` sidecars) from the project |

Shared Python dependencies live in the root `requirements.txt` (PyTorch, Transformers, OpenCV, Jupyter, and related packages). A few modules also keep their own `requirements.txt`.

## Setup

Install [uv](https://docs.astral.sh/uv/), then create the environment and install dependencies from the repository root:

```bash
brew install uv
uv venv .venv
uv pip install -r requirements.txt --python .venv/bin/python
```

If this project is on an exFAT drive, `uv pip install` can fail while verifying packages because macOS writes `._*` sidecar files. In that case, install with the virtual environment's pip instead:

```bash
.venv/bin/python -m pip install -r requirements.txt
```

Some notebooks call the OpenAI API. Put the key in a `.env` file in the working directory:

```bash
OPENAI_API_KEY=your-key
```

## Start Jupyter

From the repository root, with the virtual environment activated:

```bash
source .venv/bin/activate
jupyter lab
```

Jupyter Lab opens in the browser. Open a notebook from the layout above and run it with the kernel from this `.venv`.
