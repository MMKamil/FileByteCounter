# File Byte Counter (Assembly)

Simple program written in x86-64 assembly.

## What it does
Counts number of bytes in a file.

## Build
nasm -f elf64 main.asm -o main.o
ld main.o -o counter

## Run
./counter file.txt
