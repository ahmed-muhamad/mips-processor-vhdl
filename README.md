# Single-Cycle MIPS Processor in VHDL

A 32-bit single-cycle MIPS processor designed from the gate level up: register file, ALU, datapath, control unit and memories, connected and verified by running a MIPS test program in simulation.

| | |
|---|---|
| Course | CSE112 Computer Organization and Architecture, Ain Shams University |
| Term | Spring 2022 |
| Stack | VHDL, Xilinx ISE / ISim, GHDL |
| Type | Team project, 3 members, two phases |

## Supported instructions

| Type | Instructions |
|---|---|
| R-type | `add`, `sub`, `and`, `or`, `slt` |
| I-type | `addi`, `lw`, `sw`, `beq` |
| J-type | `j` |

## Design

**Phase 1: register file, ALU and R-type datapath**

- Register file: 32 x 32-bit registers built from parameterised flip-flops (`Flopr`), a 5-to-32 write decoder and two 32-to-1 read multiplexers, so two registers can be read and one written each cycle.
- ALU: 32-bit, with operand inversion and carry-in, which lets one adder handle both addition and subtraction; it also provides AND, OR, set-less-than and a zero flag.

**Phase 2: full processor**

- Datapath: program counter, PC+4 and branch-target adders, a shift-left-2 unit, sign extension and multiplexers for the branch, jump, register-destination, ALU-source and write-back paths.
- Control unit: a main decoder (opcode to control signals) and an ALU decoder (ALUOp and funct to ALU control), with `pcsrc = branch AND zero`.
- Top level: the `mips` core connected to instruction memory (loaded from `memfile.dat`) and data memory.

```
Main_module
 ├── mips
 │    ├── controller  (control_main_decoder, alu_decoder)
 │    └── Datapath    (Flopr PC, Adder x2, sl2, signext, MUX2x1 x4, Reg, ALU)
 ├── imem             (instruction memory, reads memfile.dat)
 └── dmem             (data memory)
```

## Verification

The testbench runs the program in [`program.asm`](MIPS%20Processor_Xilinix/program.asm), which exercises every supported instruction, including a branch that must not be taken, one that must be taken and a jump. If every instruction behaves correctly, the program finishes by storing the value 7 at address 84, and the testbench reports `NO ERRORS: Simulation succeeded`.

### Run with GHDL

The instruction memory loads `memfile.dat` from the simulator's working directory.

```sh
cd "MIPS Processor_Xilinix"
sh simulate.sh
```

### Run with Xilinx ISE or ModelSim

Open `Project_Phase_1.xise` in Xilinx ISE, or add the files listed in `simulate.sh` to a new project. Set `testbench` as the top module and make sure `memfile.dat` is in the simulator's working directory.

## Repository structure

```
MIPS Processor_Xilinix/
  Reg.vhd, Flopr.vhd, Decoder_5x32.vhd, MUX_32x1.vhd     register file (phase 1)
  ALU.vhd                                                 ALU
  Datapath.vhd, Adder.vhd, sl2.vhd, signext.vhd, MUX2x1.vhd  datapath (phase 2)
  control_main_decoder.vhd, alu_decoder.vhd, controller.vhd  control unit
  mips.vhd, imem.vhd, dmem.vhd, Main_module.vhd           processor and memories
  *_Package.vhd, datapath_pack.vhd                        component packages
  testbench.vhd, program.asm, memfile.dat, simulate.sh    full-processor verification
  ALU_TEST.vhd, Reg_TEST.vhd                              phase 1 unit testbenches
  Project_Phase_1.xise                                    Xilinx ISE project
Phase (1) Report.pdf, Phase (2) Report.pdf                design reports
```

## Documentation

- [Phase 1 report](Phase%20%281%29%20Report.pdf): register file, ALU and R-type datapath, with RTL diagrams and tests
- [Phase 2 report](Phase%20%282%29%20Report.pdf): full datapath, control unit, memories, test program and simulation results

## Team

Ahmed Ehab El-Baramony, Ahmed Mohamed Mostafa, Hesham El-Afandi.
