# A Single Cycle RV32I Processor in Verilog
## Project explanation
This is a single cycle processor design using a subset of RV32I instruction set, written in Verilog.
## Supported instructions
- R-type : add, sub, or, xor, and, sll, srl, sra, slt
- I-type : addi, lw 
- S-type : sw
- B-type : beq
- J-type : jal
## Module explanations
- instr_memory : It takes PC and fetches the instruction at that address.
- register_file : It takes the addresses of rs1, rs2 and rd, then reads the registers data and if reg_write is active, it writes the value back to the register addressed by rd.
- immediate_gen : It selects the immediate format by the opcode and produces the sign-extended immediate.
- control_unit : It decides the signals according to the instruction type.
- alu : It takes rs1 and rs2 or immediate, then performs the operation decided by the control unit.
- data_memory : It takes the memory address and writes data to the memory if mem_write is active or reads the data at that address.
- datapath : It combines all the modules with clk and rst, also keeps the PC register.
## Datapath diagram
There is a detailed datapath diagram drawn by me located in docs/datapath at the project folder.
![datapath](docs/datapath.jpg)
## How to run the simulation
There are two tests: one is a basic test to control that processor is running, then other one is a detailed test to run all other instructions. You should pick the top module as tb_datapath, and if you use the detailed test you can directly run simulation. If you want to use basic test you should change the $readmemh row in the instr_memory module, "instr.mem" to "test1.mem". Do not forget that you must locate the mem file in simulation sources.
## Expected results
Registers that the test never writes show x.
For basic test:
```
t=0 PC=x
t=5000 PC=0
t=15000 PC=4
t=25000 PC=8
t=35000 PC=12
t=45000 PC=16
t=55000 PC=20
x1 = 5
x2 = 3
x3 = 8
x4 = 8
x5 = x
x6 = x
x7 = x
x8 = x
x9 = x
x10 = x
x11 = x
x12 = x
x13 = x
x14 = x
x15 = x
x16 = x
x17 = x
mem[0] = 8, mem[1] = x
```
For detailed test:
```
t=0 PC=x
t=5000 PC=0
t=15000 PC=4
t=25000 PC=8
t=35000 PC=12
t=45000 PC=16
t=55000 PC=20
t=65000 PC=24
t=75000 PC=28
t=85000 PC=32
t=95000 PC=36
t=105000 PC=40
t=115000 PC=44
t=125000 PC=48
t=135000 PC=52
t=145000 PC=56
t=155000 PC=60
t=165000 PC=68
t=175000 PC=76
t=185000 PC=80
t=195000 PC=84
x1 = 12
x2 = 10
x3 = 2
x4 = 8
x5 = 14
x6 = 6
x7 = 1
x8 = 0
x9 = 48
x10 = -16
x11 = 1073741820
x12 = -4
x13 = 1
x14 = 1
x15 = x
x16 = 72
x17 = 48
mem[0] = x, mem[1] = 48
```


