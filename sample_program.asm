# ==================================================================
# Sample Assembly Program for CPU Testing
# ==================================================================
# This program demonstrates various instruction types and scenarios

# Data initialization (placed in data memory)
# Address 0: 0x1234
# Address 1: 0x5678
# Address 2: 0x9ABC
# Address 3: 0xDEF0

# Main program
main:
    ADDI R1, R0, 5      # R1 = 0 + 5 = 5
    ADDI R2, R0, 3      # R2 = 0 + 3 = 3
    ADD  R3, R1, R2     # R3 = R1 + R2 = 8
    SUB  R4, R3, R1     # R4 = R3 - R1 = 3

    # Memory operations
    LW   R5, 0(R0)      # R5 = Memory[0] = 0x1234
    SW   R3, 4(R0)      # Memory[4] = R3 = 8

    # Logic operations  
    AND  R6, R1, R2     # R6 = R1 & R2
    OR   R7, R1, R2     # R7 = R1 | R2
    XOR  R1, R5, R6     # R1 = R5 ^ R6

    # Branch test
    BEQ  R1, R2, skip   # Branch if R1 == R2
    ADDI R7, R7, 1      # This should execute if branch not taken

skip:
    SLT  R2, R1, R5     # R2 = (R1 < R5) ? 1 : 0

    # Jump test
    J    end            # Jump to end
    ADDI R0, R0, 0      # This should not execute (after jump)

end:
    ADDI R7, R7, 10     # Final instruction
    # Program continues...

# ==================================================================
# Machine Code Translation (for instruction memory initialization)
# ==================================================================
# 
# ADDI R1, R0, 5   → 1000_000_001_000101 → 0x8025
# ADDI R2, R0, 3   → 1000_000_010_000011 → 0x8043  
# ADD  R3, R1, R2  → 0000_001_010_011_000 → 0x0298
# SUB  R4, R3, R1  → 0001_011_001_100_000 → 0x1660
# LW   R5, 0(R0)   → 1001_000_101_000000 → 0x9280
# SW   R3, 4(R0)   → 1010_000_011_000100 → 0xA0C4
# AND  R6, R1, R2  → 0010_001_010_110_000 → 0x2298
# OR   R7, R1, R2  → 0011_001_010_111_000 → 0x329C
# XOR  R1, R5, R6  → 0100_101_110_001_000 → 0x4B88
# BEQ  R1, R2, 2   → 1011_001_010_000010 → 0xB242
# ADDI R7, R7, 1   → 1000_111_111_000001 → 0x8FC1
# SLT  R2, R1, R5  → 0101_001_101_010_000 → 0x5350
# J    13          → 1101_000000001101 → 0xD00D
# ADDI R7, R7, 10  → 1000_111_111_001010 → 0x8FCA