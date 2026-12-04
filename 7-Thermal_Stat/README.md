# Thermal Statistical Switching Analysis ($T = 300\text{ K}$)

This directory contains the batch automation script, post-processing notebook, lower-threshold switching data, and phase map comparison plots for finite-temperature ($T = 300\text{ K}$) statistical switching analysis of Sequential SOT-STT in a Synthetic Antiferromagnet (SAF) structure.

## Directory Contents

| File | Description |
| :--- | :--- |
| `Temp-stat-generate-run_mx3_files-phasemap-code.sh` | Shell script that generates and executes statistical MuMax3 `.mx3` simulations at finite temperature ($T = 300\text{ K}$) across the phase map parameter space. |
| `lower_threshold_comparison.ipynb` | Jupyter notebook used to analyze the thermal switching statistics, compare lower switching thresholds across different probability levels, and generate the `.svg` plots. |
| `manually_selected_points.txt` | Manually selected lower-threshold switching points corresponding to **80%** switching probability. |
| `manually_selected_points90.txt` | Manually selected lower-threshold switching points corresponding to **90%** switching probability. |
| `manually_selected_points95.txt` | Manually selected lower-threshold switching points corresponding to **95%** switching probability. |
| `SOT+STT_300K_prob_90.svg` | Switching phase map for Sequential SOT-STT at $T = 300\text{ K}$ highlighting the 90% switching probability threshold. |
| `SOT_Phasemap_comparison.svg` | Comparison plot of SOT phase maps and lower switching thresholds across the different switching probabilities. |

## Workflow

1. **Thermal Batch Simulation:** Run `Temp-stat-generate-run_mx3_files-phasemap-code.sh` to generate and execute repeated MuMax3 simulations at $T = 300\text{ K}$ to gather switching probability statistics.
2. **Threshold Extraction & Comparison:** Use `lower_threshold_comparison.ipynb` along with the extracted lower-threshold files (`manually_selected_points*.txt` for 80%, 90%, and 95% switching probabilities) to generate `SOT+STT_300K_prob_90.svg` and `SOT_Phasemap_comparison.svg`.

## Requirements

* **MuMax3** (for executing generated `.mx3` scripts)
* **Bash** (for running the `.sh` automation script)
* **Python 3 / Jupyter Notebook** (for running `lower_threshold_comparison.ipynb`)
