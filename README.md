<div align="center">

# ⚙️ CSE233 – Assignment 2: Process Management, Linker & Loader

**Operating Systems · Lab 5 exercises in C on Ubuntu Linux**

[![build](https://github.com/yomnaElmenawy/CSE-233-Operating-System-Assignment2/actions/workflows/build.yml/badge.svg)](https://github.com/yomnaElmenawy/CSE-233-Operating-System-Assignment2/actions/workflows/build.yml)
[![C](https://img.shields.io/badge/C-C99-A8B9CC?style=flat-square&logo=c&logoColor=black)](#)
[![GCC](https://img.shields.io/badge/GCC-build-orange?style=flat-square)](#)
[![Linux](https://img.shields.io/badge/Ubuntu-Linux-E95420?style=flat-square&logo=ubuntu&logoColor=white)](#)
[![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)](LICENSE)

</div>

---

## 📋 Exercises

| # | Topic | Files / Commands |
|---|---|---|
| 1 | Process creation with `fork()` | `process_creation.c` |
| 2 | Running a process in the background | `sleep 300 &` → `jobs` |
| 3 | Terminating a process | `ps aux \| grep sleep` → `kill <PID>` |
| 4 | Pausing and resuming a process | `kill -STOP <PID>` → `kill -CONT <PID>` |
| 5 | Role of the **linker** — combining multiple files | `file1.c` + `file2.c` → `linker_example` |
| 6 | Role of the **loader** — shared libraries | `simple_program.c` → `ldd loader_example` |

Full written answers are in [`Answers.txt`](Answers.txt).

---

## 🚀 Build & Run

**Requirements:** GCC and `make` on Linux (`sudo apt install build-essential`).

```bash
git clone https://github.com/yomnaElmenawy/CSE-233-Operating-System-Assignment2.git
cd CSE-233-Operating-System-Assignment2

make         # compile all programs
make run     # run all examples in order
make clean   # remove compiled files
```

### Sample output

```text
1. fork() example:
Child process.  PID: 1438, parent PID: 1437
Parent process. PID: 1437, created child PID: 1438
Child 1438 finished with exit code 0

2. Linker example:
Hello from file1!

3. Loader example:
This is a simple program.
	linux-vdso.so.1
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6
	/lib64/ld-linux-x86-64.so.2
```

The parent calls `waitpid()`, so the child never becomes a zombie and the output always finishes before the shell prompt returns.

---

## 🔗 What is the job of the Linker?

The **linker** works at **build time**. It takes several object files (`.o`) and combines them into one executable, resolving function calls and variables across files.
Example: `hello()` is *declared* in `file2.c` and *defined* in `file1.c`; the linker connects the call to the definition.

## 📦 What is the job of the Loader?

The **loader** works at **run time**. When you execute `./program`, it:
- loads the executable into memory
- sets up the stack and heap
- loads the shared libraries it needs (e.g. `libc.so.6`), which you can list with `ldd`

### Linker vs Loader

| Aspect | Linker | Loader |
|---|---|---|
| Phase | Build time | Run time |
| Input | Object files (`.o`) | Executable file |
| Output | Single executable | Running process in memory |
| Main task | Resolve symbols | Load code + shared libraries |

---

## 🖼️ Screenshots

| Exercise | Screenshot |
|---|---|
| 1 — `fork()` source | ![fork source](screenshots/ex1-fork-source.png) |
| 2 & 3 — background job, `jobs`, `ps`, `kill` | ![background and kill](screenshots/ex2-3-background-jobs-and-kill.png) |
| 4 — `kill -STOP` / `kill -CONT` | ![stop and continue](screenshots/ex4-stop-and-continue.png) |
| 5 — `file1.c` | ![file1](screenshots/ex5-file1-source.png) |
| 5 — `file2.c` | ![file2](screenshots/ex5-file2-source.png) |
| 5 — linking and running | ![linker run](screenshots/ex5-linker-build-and-run.png) |
| 5 — relinking after changing `file1.c` | ![linker after change](screenshots/ex5-linker-after-change.png) |
| 6 — `simple_program.c` | ![simple program](screenshots/ex6-simple-program-source.png) |

---

## 📁 Project Structure

```
├── process_creation.c   # Exercise 1 — fork(), getpid(), getppid(), waitpid()
├── file1.c              # Exercise 5 — defines hello()
├── file2.c              # Exercise 5 — main() calls hello()
├── simple_program.c     # Exercise 6 — inspected with ldd
├── Makefile             # make / make run / make clean
├── Answers.txt          # Written answers for every exercise
└── screenshots/         # Terminal screenshots from Ubuntu
```

## 🛠️ Environment

- **Compiler:** GCC, built with `-Wall -Wextra -std=c99`
- **OS:** Ubuntu Linux (POSIX)

## 📄 License

MIT — see [LICENSE](LICENSE).
