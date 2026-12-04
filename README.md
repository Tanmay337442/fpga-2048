# ECE241 Final Project - 2048 FPGA Game

### Game Overview
We created an interactive 2048 FPGA game on the Altera Cyclone V DE1-SoC FPGA Board. Our game is inspired by the original 2048 created by Gabriele Cirulli. The game consists of a 4x4 grid, where users move squares with powers of 2 up, down, left, and right. The game is played on a VGA display with a keyboard using the WASD keys to move, and KEY[0] for reset. LEDR[9:6] shows the keys pressed on the keyboard, and LEDR[1:0] shows the game state.
Squares with the same value merge into each other and increase the new square value and score by the next power of 2. The objective of the game is to continue shifting the squares until you create a square that has the value 2048! Furthermore, the game is lost when there are no more available moves, and the game must be reset to play again.

### Verilog Module Descriptions
| Module | Description |
| --- | --- |
| transpose.v | Move Game Logic - Transposes the grid across the main diagonal |
| flip.v | Move Game Logic - Flips the grid across a vertical centre line |
| compact.v | Move Game Logic - Removes the space between non-zero squares |
| combine.v | Move Game Logic - Compares adjacent squares and increments the value for the same squares |
| endChecker.v | Identifies if a game has any empty squares, whether any square has the value 2048, and if the game has been lost |
| keyboardcontroller.v and inputcontroller.v | Handles input coming from the PS/2 keyboard (WASD) and game reset |
| movecontroller.v | Determines and applies the order of transpose, flip, compact, combine for handling up, down, left, right movement to grid |
| gamecontroller.v | Instantiates game modules and uses an FSM to control logic before VGA upload |
| gridmemory.v | 4-bit registers to store each square's value |
| scoreCalc.v and scoreconversion.v | Accumulator and register for updating total score and Double Dabble Algorithm to convert binary score to BCD for VGA display |
| random.v | Pseudo-random square placement for new 2 squares after a move using a linear feedback shift register |
| validitychecker.v | Compares stored grid with new grid using a comparator with XOR logic |
| init.v | Produces an initialized grid with random square placement when the game is reset |
| gamestatefsm.v | An FSM that determines the state of the current game: INIT, WIN, LOSS, PLAYING |
| render.v | Displays the MIF files for score, square values, and three backgrounds depending on the game state, and values from game logic modules on the VGA Display Monitor |

### Game Controls
| Input | Control |
| --- | --- |
| KEY[0] | Full game reset and board init with randomly placed squares |
| W (Keyboard) | Move full grid up |
| A (Keyboard) | Move full grid left |
| S (Keyboard) | Move full grid down |
| D (Keyboard) | Move full grid right |

### Game Operation on the DE1-SoC Board
1. Download the 2048 folder containing the MIF folder, vga_adapter, and Verilog files.
2. In Quartus, open 2048.qpf, which is the Quartus Project File.
3. Ensure the board is set to 5CSEMA5F31C6.
4. Ensure the FPGA board is connected to the PS/2 keyboard and VGA monitor.
5. Compile and run the game.

### Simulation with Testbenches
You can run the available testbenches in ModelSim through ``` cd ..\<simulation-folder>\ModelSim```, then run ```do testbench.tcl```.
Ensure that the top module for the simulation is present. The folder structure should appear as follows:
```
<simulation-folder>/
├── <top.v-file>
└── ModelSim/
    ├── testbench.tcl
    ├── wave.do
    └── testbench.v
```

