# Project: Compiling a simple C Program using GCC and Makefile part2

## Table of Contents

1. [Introduction](#introduction)  
2. [Requirements](#requirements)  
3. [Exercise](#exercises)
4. [Solution](#solution)  
5. [Project Structure](#project-structure)  
6. [Manual Compilation](#manual-compilation)  
7. [Compilation with Makefile](#compilation-with-makefile)  
8. [Cleaning the Project](#cleaning-the-project)  
9. [Makefile Symbols and Commands Explanation](#makefile-symbols-and-commands-explanation)  


---

## Introduction

It is second part of project which demonstrates solution how to compile a simple C program with additional folder using the GCC compiler in the MSYS2 MinGW64 environment, and how to use a Makefile to automate the build process.

---

## Requirements

- 64-bit Windows system  
- Internet connection (to download MSYS2)  

---

## Exercises
Download the first part of project "gcc_make_manual_part1".
Create new folder "hello". Cut the files hello.c and hello.h files and paste to hello folder. Try to compile the project.
Check the outputs from compiler. Please try to solve it.

---

## Solution
Below you will find the solution to the exercise problem.
The option -I<dir> tells the compiler to add <dir> to the list of directories it searches for header files during compilation.
For example, -Ihello means: "When you see #include <file.h>, also look inside the 'hello/' directory."
---

## Project Structure
<pre lang="markdown"> <code> ``` 
/gcc_make_manual
/gcc_make_manual
│
├── main.c
├── Makefile
└── hello/
    ├── hello.c
    └── hello.h

``` </code> </pre>

---

## Manual Compilation
To compile manually, run MINGW terminal and go to target director by:
   cd C:/Users/UserName/projectXYZ
Check location by command:
   pwd
New command should take into considaration new folder "hello". Type the following command:
   gcc -Wall -g -Ihello -o main.exe main.c hello/hello.c
New file main.exe should be created. To run application type command:
   ./main.exe
String "Hello from hello.c!" is printed

---

## Compilation with Makefile
To build the project automatically, just run:
   make
The Makefile will handle dependencies and apply proper flags.New file main.exe should be created. To run application type command:
   ./main.exe
String "Hello from hello.c!" is printed

---

## Cleaning the Project
   make clean

---

## Makefile Symbols and Commands Explanation
1. $(CC) — variable that holds the compiler command (gcc in this case). The $() syntax is used to reference Makefile variables.

2. -c — compile source files into object files (.o) without linking.

3. -f (used with rm -f) — force removal of files without prompting, ignoring nonexistent files.

4. rm — Unix command to remove files.

5. $@ is the target filename,
