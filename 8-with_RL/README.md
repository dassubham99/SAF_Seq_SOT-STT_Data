# Sequential SOT-STT Switching with Reference Layer (RL) Effect ($T = 0\text{ K}$)

This directory contains the demagnetizing field profiles, batch automation scripts, post-processing notebooks, switching matrices, and phase maps for Sequential SOT-STT switching in a Synthetic Antiferromagnet (SAF) structure incorporating the stray/demagnetizing field contribution of the Reference Layer (RL). Simulations are performed at $T = 0\text{ K}$ with a fixed STT pulse ($j_{\text{STT}} = 4 \times 10^{11}\text{ A/m}^2$, $\tau_{\text{STT}} = 0.1\text{ ns}$) across both switching directions.

## Subdirectories

| Subdirectory | Switching Direction | Description |
| :--- | :--- | :--- |
| `T_0K-colormap-contrast1-STT-4e11-0.1ns-w-RL-effc/` | Forward | SOT phase maps and switching-time matrices including the RL demagnetizing field effect. |
| `T_0K-colormap-contrast1-STT-4e11-0.1ns-w-RL-effc-reverse/` | Reverse | SOT phase maps and switching-time matrices for reverse switching including the RL demagnetizing field effect. |

## Contents of Each Subdirectory

| File | Description |
| :--- | :--- |
| `B_demag000000-with-RL.ovf` | Demagnetizing field profile extracted in the presence of the Reference Layer (RL). |
| `B_demag000000-without-RL.ovf` | Demagnetizing field profile extracted in the absence of the Reference Layer (RL). Subtracting this from `B_demag000000-with-RL.ovf` isolates the demagnetizing field contribution of the RL. |
| `generate-run_mx3_files-general-code.sh` | Shell script that generates and executes MuMax3 `.mx3` simulation files incorporating the RL field contribution across the SOT parameter sweep. |
| `matrixcreator.ipynb` | Jupyter notebook used to parse MuMax3 outputs, construct switching and switching-time matrices, and generate the phase map plots. |
| `switching_output-resolution_matrix-FL1.txt` | Matrix of final switching states (resolution sweep) for Free Layer 1 (FL1). |
| `switching_output-resolution_matrix-FL2.txt` | Matrix of final switching states (resolution sweep) for Free Layer 2 (FL2). |
| `switching_time_output_matrix-FL1.txt` | Matrix of extracted switching times for Free Layer 1 (FL1). |
| `switching_time_output_matrix-FL2.txt` | Matrix of extracted switching times for Free Layer 2 (FL2). |
| `switching_time_max-output-matrix.txt` | Matrix of the maximum switching times between FL1 and FL2. |

## Workflow

1. **RL Field Extraction:** Subtract `B_demag000000-without-RL.ovf` from `B_demag000000-with-RL.ovf` to obtain the net demagnetizing field contribution from the Reference Layer.
2. **Batch Simulation:** Navigate into the target subdirectory and run `generate-run_mx3_files-general-code.sh` to generate and execute the MuMax3 simulations with the RL field included.
3. **Matrix Generation & Plotting:** Execute `matrixcreator.ipynb` to extract switching outcomes and switching times into the `.txt` matrices and generate the `.png` and `.svg` phase maps.

## Requirements

* **MuMax3** (for executing generated `.mx3` scripts and reading `.ovf` field files)
* **Bash** (for running the `.sh` automation scripts)
* **Python 3 / Jupyter Notebook** (for running `matrixcreator.ipynb`)
