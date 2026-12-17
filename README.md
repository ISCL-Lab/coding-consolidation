# Coding Consolidation

Takes xslx files of experimenter-coded data and returns a merged .xslx that highlight coding differences for processing.

## Installation

```bash

# You will need both R and Python installed on your computer for this to run

git clone https://github.com/ISCL-Lab/coding-consolidation.git
cd coding-consolidation
python -m venv .venv

# On Windows
.venv\Scripts\activate
# On Mac/Linux
source .venv/bin/activate

pip install -r requirements.txt
```
When you're done:

```bash
deactivate
```

## Usage

Place input .xslx files into src/Input, recieve output .xslx in src/Output.

```bash
# Then Run this line
python src/main.py

```


## Credits

Jaewon Cha & Maximilian Englert
