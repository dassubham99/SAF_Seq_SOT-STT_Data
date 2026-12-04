# SOT-Assisted STT Phase Maps ($T = 0\text{ K}$)

This directory contains batch simulation scripts, post-processing notebooks, switching matrices, and Spin-Transfer Torque (STT) phase maps for a Synthetic Antiferromagnet (SAF) structure at $T = 0\text{ K}$. Each subdirectory corresponds to a fixed Spin-Orbit Torque (SOT) pre-pulse condition, with STT current amplitude and pulse width swept (including high-contrast resolution below $j_{\text{STT}} = 1 \times 10^{11}\text{ A/m}^2$).

## Subdirectories

| Subdirectory | Fixed SOT Parameters | Notes |
| :--- | :--- | :--- |
| `T_0K-SOT-10.6e12-0.08ns-STTcolormap-contrast-below_1e11stt/` | $j_{\text{SOT}} = 10.6 \times 10^{12}\text{ A/m}^2$, $\tau_{\text{SOT}} = 0.08\text{ ns}$ | Standard STT phase map and switching-time matrices. |
| `T_0K-SOT-10.8e12-0.076ns-STTcolormap-contrast-below_1e11stt/` | $j_{\text{SOT}} = 10.8 \times 10^{12}\text{ A/m}^2$, $\tau_{\text{SOT}} = 0.076\text{ ns}$ | Also includes `diff-STTdensity-stochastic.svg` for stochastic switching analysis across STT densities. |
| `T_0K-SOT-10.8e12-0.08ns-STTcolormap-contrast-below_1e11stt/` | $j_{\text{SOT}} = 10.8 \times 10^{12}\text{ A/m}^2$, $\tau_{\text{SOT}} = 0.08\text{ ns}$ | Standard STT phase map and switching-time matrices. |

## Contents of Each Subdirectory

| File | Description |
| :--- | :--- |
| `generate-run_mx3_files-general-code.sh` | Shell script that generates and executes MuMax3 `.mx3` simulation files across the STT current amplitude and pulse width sweep for the fixed SOT pulse. |
| `matrixcreator.ipynb` | Jupyter notebook used to parse MuMax3 outputs, build switching and switching-time matrices, and generate the `.svg` phase maps. |
| `switching_output-resolution_matrix-FL1.txt` | Matrix of final switching states (resolution sweep) for Free Layer 1 (FL1). |
| `switching_output-resolution_matrix-FL2.txt` | Matrix of final switching states (resolution sweep) for Free Layer 2 (FL2). |
| `switching_time_output_matrix-FL1.txt` | Matrix of extracted switching times for Free Layer 1 (FL1). |
| `switching_time_output_matrix-FL2.txt` | Matrix of extracted switching times for Free Layer 2 (FL2). |
| `switching_time_max-output-matrix.txt` | Matrix of the maximum switching times between FL1 and FL2. |

## Workflow

1. **Batch Simulation:** Navigate into a target subdirectory and run `generate-run_mx3_files-general-code.sh` to generate and execute the MuMax3 simulations for the STT parameter sweep.
2. **Matrix Generation & Plotting:** Execute `matrixcreator.ipynb` to extract switching outcomes and switching times into the `.txt` matrices and generate the `.svg` phase maps.

## Requirements

* **MuMax3** (for executing generated `.mx3` scripts)
* **Bash** (for running the `.sh` automation scripts)
* **Python 3 / Jupyter Notebook** (for running `matrixcreator.ipynb`)
