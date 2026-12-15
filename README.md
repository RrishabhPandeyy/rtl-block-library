# rtl-block-library

Parameterised, lint-clean SystemVerilog building blocks with self-checking testbenches and one-command regression. Built as Phase 1 of a 30-month RTL/SoC design engineering programme.

## Build and Run
```bash
git clone https://github.com/RrishabhPandeyy/rtl-block-library.git
cd rtl-block-library
make regress
```

## Results
| Block | Status | Notes |
| :--- | :--- | :--- |
| `smoke_inv` | Pass | CI scaffold verification block |

## Out of Scope
- Synthesis area/timing numbers (added starting in P1.3)
