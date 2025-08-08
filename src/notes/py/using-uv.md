# Using `uv` for Python

Using  [uv](https://docs.astral.sh/uv/) for environment and package management as a all-in-one replacement for pip, pip-tools etc.

### Create a new Virtual environment

```bash
# create new virtual env in a folder .venv
uv venv .venv

# create new virtual env with pip installed
uv venv --seed
```

### Activate the virtual environment

```bash
source .venv/bin/activate
```

### Install dependencies using `uv add`

```bash
uv add numpy pandas

# or using their pip compatible interface,
uv pip install numpy pandas
```

### Run a python project with environment setup directly with `uv`

```bash
uv run ./path/to/project-file.py
```
