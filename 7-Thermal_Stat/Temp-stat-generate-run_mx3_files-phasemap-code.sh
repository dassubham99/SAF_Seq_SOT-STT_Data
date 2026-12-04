#!/bin/bash
# Author:- Subham Das

# Assign jobs to GPU 0 or 1
export CUDA_VISIBLE_DEVICES=0

# Define the range of SOT current density (j_SOT) values
start_j_SOT=9e12
end_j_SOT=12e12
step_j_SOT=0.2e12

# Define the range of SOT pulsewidth (tau_SOT) values in seconds
start_tau_SOT=0.004e-9
end_tau_SOT=0.1e-9
step_tau_SOT=0.004e-9

# Define the range of seed values
start_seed=101
end_seed=120
increment=1

# Base name for the output files
base_filename="for-values"

# Template for the .mx3 file content
mx3_template=$(cat <<EOF
// author:- Subham Das
// mumax3 encoded
// Simulation of a Synthetic Antiferromagnet based MTJ with only SOT pulse

// Define the material parameters for both FM layer
M_sFM := 1e6 			//saturation magnetization (A/m)
KuFM1 := 0.8e6			// 1st order anisotropy constant
//KuFM2 := 0.133e5		// 2nd order anisotropy constant
d_thick := 1e-9 		// thickness of both layers (m)
Diam := 20e-9 			// diameter of both layers (m)
alphaFM := 0.1
AexFM := 16e-12			// ferromagnetic exchange coupling (J/m)
K_effFM := KuFM1  - 0.5 * mu0 * M_sFM * M_sFM			//effective uniaxial anisotropy constant (J/m3)
Bk_effFM := 2*K_effFM/M_sFM
print(K_effFM)
print(Bk_effFM)
// //enabledemag = false

// Define the cell parameters
x_ycells := 64			// no. of cells along x and y direction
zcells := 3				// no. of cells along z direction
cell_sizexy := Diam / x_ycells
cell_sizez := d_thick

SetGridSize(x_ycells, x_ycells, zcells)
SetCellSize(cell_sizexy, cell_sizexy, cell_sizez)

//Define layers and geometry
layer_1 := layer(0).intersect(cylinder(Diam, inf))		//FM Layer 1
layer_2 := layer(2).intersect(cylinder(Diam, inf))		//FM Layer 2

SetGeom(layer_1.add(layer_2))
DefRegion(1, layer_1)
DefRegion(2, layer_2)

//Define Regional material parameters

//For FM-1
Msat.SetRegion(1, M_sFM)
Aex.SetRegion(1, AexFM)
alpha.SetRegion(1, alphaFM)
Ku1.SetRegion(1, KuFM1)
anisU.SetRegion(1, vector(0.0, 0.0, 1.0))

//For FM-2
Msat.SetRegion(2, M_sFM)
Aex.SetRegion(2, AexFM)
alpha.SetRegion(2, alphaFM)
Ku1.SetRegion(2, KuFM1)
anisU.SetRegion(2, vector(0.0, 0.0, 1.0))

//Define the Inter-Layer Exchange Coupling
//cell_sizez := d_thick  (cellsize along z direction)
J_ex := -0.2 		//(in Tesla)
AFMAex:= M_sFM * J_ex * cell_sizez * cell_sizez 		// (in J/m)

prefactorZ := Const( (2 * AFMAex) / (M_sFM * cell_sizez * cell_sizez))

shif_up := Mul(Add(Mul(Const(-1),m),Shifted(m,0,0, 2)),Shifted(Const(1),0,0, 2))
shif_down := Mul(Add(Mul(Const(-1),m),Shifted(m,0,0,-2)),Shifted(Const(1),0,0,-2))

Bc_exc := Mul(prefactorZ, Add(shif_up,shif_down))
AddFieldTerm(Bc_exc)
addEdensTerm(Mul(Const(-0.5), Dot(Bc_exc, M_full)))

OutputFormat = OVF2_TEXT
tableadd(m.region(1))
tableadd(m.region(2))
tableadd(E_total)

AutoSave(m, 1e-11)
//autosave(m.region(1), 1e-10)
//autosave(m.region(2), 1e-10)

TableAutoSave(0.1e-12)

Temp = 300      // in Kelvin

// Intiate loop for 30 different seeds
seed := SEED_VALUE	//user-defined variable(random seed)
Thermseed(seed)

//FixDt = 0.1e-13

//Define relax magnetization
m.setregion(1, uniform(0.,0.,-1.))
m.setregion(2, uniform(0.,0.,1.))
minimize()
//m.LoadFile("m_full_relax.ovf")

//Apply SOT in Layer 1
// set up spacer layer parameters
lambda = 1
Pol.SetRegion(1, 0.12)
Pol.SetRegion(2, 0.0)

epsilonprime = 0
FreeLayerThickness = d_thick
fixedlayer = vector(0.0, 1.0, 0.0)

// send SOT current
j_SOT := J_SOT_VALUE       // current density in A/m2
J.setregion(1, vector(0, 0, j_SOT))
J.setregion(2, vector(0, 0, 0))

run(TAU_SOT_VALUE)

//Apply STT in Layer 1
// set up spacer layer parameters
lambda = 1
Pol.SetRegion(1, 0.0)
Pol.SetRegion(2, 0.66)

epsilonprime = 0
FreeLayerThickness = d_thick
fixedlayer = vector(0.0, 0.0, -1.0)

// send STT current
j_STT := 4e11       // current density in A/m2
J.setregion(1, vector(0, 0, 0))
J.setregion(2, vector(0, 0, j_STT))

tau_STT := 0.1e-9  // STT pulse-width
run(tau_STT)

//Final relax
J = vector(0, 0, 0)
run(1.5e-9 - tau_STT - TAU_SOT_VALUE)
EOF
)

# Loop over the range of j_SOT values
for j_SOT in $(seq $start_j_SOT $step_j_SOT $end_j_SOT)
do
    # Loop over the range of tau_SOT values
    for tau_SOT in $(seq $start_tau_SOT $step_tau_SOT $end_tau_SOT)
    do
        # Loop over the range of seed values
        for ((seed=$start_seed; seed<=$end_seed; seed+=increment))
        do

            # Create a filename based on the current j_SOT and tau_SOT and seed
            filename="${base_filename}-jSOT-${j_SOT}-tauSOT-${tau_SOT}-for-seed-${seed}.mx3"

            # Replace the placeholders with the current j_SOT and tau_SOT values
            mx3_content="${mx3_template//J_SOT_VALUE/$j_SOT}"
            mx3_content="${mx3_content//TAU_SOT_VALUE/$tau_SOT}"
            mx3_content="${mx3_content//SEED_VALUE/$seed}"

            # Write the new .mx3 file
            echo "$mx3_content" > "$filename"

            # Message indicating the .mx3 file has been created
            echo "File $filename generated."

            # Run MuMax3 with the generated .mx3 file
            mumax3 "$filename"

            # Message indicating the simulation has completed
            echo "Simulation for $filename completed."
        done
    done
done

echo "All .mx3 files have been generated and excecuted."

