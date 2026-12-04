# Sequential SOT-STT Switching Simulation

This directory contains the MuMax3 simulation scripts, post-processing notebook, comparing Pure Spin-Orbit Torque (SOT) and Sequential SOT-STT switching in a Synthetic Antiferromagnet (SAF) structure.

## Directory Contents

| File | Description |
| :--- | :--- |
| `for-values-jSOT-9.6e12-tauSOT-0.1ns-only-FL1.mx3` | MuMax3 simulation script for Pure SOT switching ($j_{\text{SOT}} = 9.6 \times 10^{12}\text{ A/m}^2$, $\tau_{\text{SOT}} = 0.1\text{ ns}$). |
| `SOT+STT-for-values-jSOT-9.6e12-tauSOT-0.1ns-jSTT-10e11-0.1ns.mx3` | MuMax3 simulation script for Sequential SOT-STT switching ($j_{\text{SOT}} = 9.6 \times 10^{12}\text{ A/m}^2$, $\tau_{\text{SOT}} = 0.1\text{ ns}$, $j_{\text{STT}} = 10 \times 10^{11}\text{ A/m}^2$, $\tau_{\text{STT}} = 0.1\text{ ns}$). |
| `plotter_python.ipynb` | Jupyter notebook used to analyze the simulation outputs and generate the `.svg` plots. |

## Workflow

1. **Simulation:** Run both `.mx3` scripts in MuMax3 to generate magnetization switching data for the Pure SOT and Sequential SOT-STT cases.
2. **Analysis & Plotting:** Execute `plotter_python.ipynb` to process the MuMax3 output data and generate `2d-mz-plots.svg` and `dot-product-plot.svg`.

## Requirements

* **MuMax3** (for running `.mx3` simulations)
* **Python 3 / Jupyter Notebook** (for running `plotter_python.ipynb`)
