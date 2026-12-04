# Pure STT (Continuous) Switching Simulation

This directory contains the MuMax3 simulation script, post-processing notebook, and extracted switching data for continuous Spin-Transfer Torque (STT) switching in a Synthetic Antiferromagnet (SAF) structure.

## Directory Contents

| File | Description |
| :--- | :--- |
| `STT_continuous_code.mx3` | MuMax3 simulation script. Varying the STT current density (`j_STT`) generates the switching data. |
| `plotter_python.ipynb` | Jupyter notebook used to analyze the simulation output, extract switching times, and generate the $m_z$ plots. |
| `STT-continuous.xlsx` | Compiled switching time data extracted from the simulations. |

## Workflow

1. **Simulation:** Run `STT_continuous_code.mx3` in MuMax3 across different values of `j_STT` to obtain the time-dependent magnetization data.
2. **Data Extraction & Plotting:** Execute `plotter_python.ipynb` to parse the MuMax3 output, calculate switching times.
3. **Data Storage:** Record the extracted switching times in `STT-continuous.xlsx`.


## Requirements

* **MuMax3** (for running `.mx3` simulations)
* **Python 3 / Jupyter Notebook** (for running `plotter_python.ipynb`)
