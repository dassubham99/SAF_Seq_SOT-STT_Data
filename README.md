# SAF Sequential SOT-STT Switching Data
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24831221.svg)](https://doi.org/10.5281/zenodo.24831221)

This repository contains the MuMax3 simulation scripts, batch automation shell scripts, post-processing Jupyter notebooks, extracted switching matrices, and Minimum Energy Path (MEP) calculations for Spin-Transfer Torque (STT), Spin-Orbit Torque (SOT), and Sequential SOT-STT switching in a Synthetic Antiferromagnet (SAF) based MTJ.

## Repository Structure

| Folder | Description |
| :--- | :--- |
| [`1-Pure_STT_cont/`](./1-Pure_STT_cont/) | Continuous pure STT switching simulations (`j_STT` sweep), extracted switching times (`.xlsx`), 2D $m_z$ plots, and FL1/FL2 animations. |
| [`2-Pure_STT_Pulse/`](./2-Pure_STT_Pulse/) | Pulsed pure STT current amplitude and pulse width sweeps, switching/switching-time matrices, phase maps, FL2 dynamics animation, and $T = 300\text{ K}$ data (`For_T_300K/`). |
| [`3-Pure_SOT_Pulse/`](./3-Pure_SOT_Pulse/) | Pulsed pure SOT current amplitude and pulse width sweeps, FL1/FL2/max switching-time matrices, and phase maps. |
| [`4-Seq_SOT_STT_Switch/`](./4-Seq_SOT_STT_Switch/) | Direct comparison of Pure SOT and Sequential SOT-STT switching trajectories, 2D $m_z$ plots, magnetization dot-product plots, and FL1/FL2 animations. |
| [`5-SOT_colormaps_with_STT/`](./5-SOT_colormaps_with_STT/) | SOT current amplitude and pulse width phase maps assisted by a fixed STT pulse ($j_{\text{STT}} = 4 \times 10^{11}\text{ A/m}^2$, $\tau_{\text{STT}} = 0.1\text{ ns}$), including high-SOT stochastic regime plots. |
| [`6-SOT_with_STT_colormaps/`](./6-SOT_with_STT_colormaps/) | STT phase maps at $T = 0\text{ K}$ (including high-contrast resolution below $1 \times 10^{11}\text{ A/m}^2$) for three fixed SOT pre-pulse conditions (`10.6e12 / 0.08ns`, `10.8e12 / 0.076ns`, `10.8e12 / 0.08ns`). |
| [`7-Thermal_Stat/`](./7-Thermal_Stat/) | Finite-temperature ($T = 300\text{ K}$) statistical switching simulations and lower-threshold phase map comparisons for 80%, 90%, and 95% switching probabilities. |
| [`8-with_RL/`](./8-with_RL/) | Sequential SOT-STT phase maps at $T = 0\text{ K}$ incorporating the Reference Layer (RL) demagnetizing field contribution (extracted from `with-RL` and `without-RL` `.ovf` profiles) for both forward and reverse switching. |
| [`9-MEP/`](./9-MEP/) | Minimum Energy Path (MEP) calculations via the simplified string method for coherent (`AP1 → AP2`, `AP1 → P2`) and vortex-mediated (`AP1 → P2`) pathways, plus combined energy profile plots. |

## General Workflow

1. **Simulations:** Individual cases are run directly via `.mx3` scripts in MuMax3, while parameter sweeps and thermal statistics are automated using the `.sh` scripts in each respective directory.
2. **Post-Processing & Visualization:** Each directory includes Jupyter notebooks (`.ipynb`) to parse MuMax3 outputs, construct switching and switching-time matrices (`.txt`), and generate publication-ready `.svg`/`.png` plots.
3. **Details:** Refer to the individual `README.md` file inside each folder for file-level descriptions and specific simulation parameters.

## Requirements

* **MuMax3 (v3.11)** (`mumax3.11`) for running all micromagnetic simulations
* **Bash** for executing batch simulation `.sh` scripts
* **Python 3 / Jupyter Notebook** with the following packages:
  * `numpy`
  * `scipy`
  * `matplotlib`
  * `plotly`
  * `pandas`
  * `pyvista[all]`

You can install the required Python packages via `pip`:

```bash
pip install numpy scipy matplotlib plotly pandas "pyvista[all]"
