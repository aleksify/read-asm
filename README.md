# C to x86-64 Assembly

Read assembly by compiling any C code into x86-64 asm using a Docker Debian image — both optimized and unoptimized versions side by side.

## Usage

```sh
make build   # build the docker image
make run     # compile loop.c and output loopO0.asm and loopO2.asm
make clean   # remove the docker image
```

To use your own file, change `FILE` in the Makefile:

```makefile
FILE := your_file.c
```

## Output

- `loopO0.asm` — unoptimized (`-O0`), verbose, mirrors source structure
- `loopO2.asm` — optimized (`-O2`), compact, shows what the compiler actually runs

Both use Intel syntax.
