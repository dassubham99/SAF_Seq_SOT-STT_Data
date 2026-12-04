# Pure SOT (Pulse) Switching Simulation

This directory contains the batch automation script, post-processing notebook, switching matrices for pulsed Spin-Orbit Torque (SOT) switching in a Synthetic Antiferromagnet (SAF) structure.

## Directory Contents

| File | Description |
| :--- | :--- |
| `generate-run_mx3_files-general-code.sh` | Shell script that generates and executes MuMax3 `.mx3` simulation files across a sweep of SOT current amplitudes and pulse widths. |
| `matrixcreator.ipynb` | Jupyter notebook used to parse the MuMax3 outputs, construct switching and switching-time matrices, and generate the phase map plots. |
| `switching_output-resolution_matrix-FL1.txt` | Matrix of final switching states (resolution sweep) for Free Layer 1 (FL1). |
| `switching_output-resolution_matrix-FL2.txt` | Matrix of final switching states (resolution sweep) for Free Layer 2 (FL2). |
| `switching_time_output_matrix-FL1.txt` | Matrix of extracted switching times for Free Layer 1 (FL1). |
| `switching_time_output_matrix-FL2.txt` | Matrix of extracted switching times for Free Layer 2 (FL2). |
| `switching_time_max-output-matrix.txt` | Matrix of the maximum switching times between FL1 and FL2. |
| `only-SOT-phasemap-1.png` | Switching phase map for pure SOT pulse excitation. |

## Workflow

1. **Batch Simulation:** Run `generate-run_mx3_files-general-code.sh` to automatically generate and run MuMax3 simulations for varying SOT current amplitudes and pulse widths.
2. **Matrix Generation & Plotting:** Execute `matrixcreator.ipynb` to extract switching outcomes and switching times into the `.txt` matrix files and generate the `.png` and `.svg` phase maps.

## Requirements

* **MuMax3** (for executing generated `.mx3` scripts)
* **Bash** (for running the `.sh` automation script)
* **Python 3 / Jupyter Notebook** (for running `matrixcreator.ipynb`)
