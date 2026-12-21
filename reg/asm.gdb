# Intel syntax matches NASM.
set disassembly-flavor intel
set pagination off

# Source above disassembly on the left, registers on the right.
tui new-layout asm101 { -horizontal { src 1 asm 1 } 1 regs 1 } 3 status 0 cmd 1
layout asm101
focus cmd


