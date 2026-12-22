#!/bin/sh
# Compile and simulate the full processor with GHDL.
# Expected result: "NO ERRORS: Simulation succeeded" (the testbench stops the run with that message).
set -e
cd "$(dirname "$0")"
mkdir -p work
for f in Flopr Decoder_5x32 MUX_32x1 Project_Package Reg ALU sl2 MUX2x1 Adder signext \
         datapath_pack Datapath control_main_decoder alu_decoder Control_Package controller \
         MIPS_Package mips imem dmem Main_Module_Package Main_module testbench; do
  ghdl -a --std=08 -fsynopsys --workdir=work "$f.vhd"
done
ghdl -e --std=08 -fsynopsys --workdir=work testbench
ghdl -r --std=08 -fsynopsys --workdir=work testbench --stop-time=2us || true
