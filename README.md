# Parameterized Synchronous FIFO — UVM Verification

## Overview

A functional verification project for a parameterized synchronous FIFO,
implemented in SystemVerilog using the Universal Verification Methodology (UVM).

The project combines constrained-random testing, directed testing,
assertions, functional coverage, and automated regression.

## Verification Architecture

```text
Test
└── Environment
    ├── Agent
    │   ├── Sequencer
    │   ├── Driver
    │   └── Monitor
    ├── Scoreboard
    └── Coverage Subscriber
```

## Verification Features

- Parameterized data width and FIFO depth
- Constrained-random stimulus generation
- Directed boundary-condition testing
- Queue-based reference model and automated scoreboard
- SystemVerilog Assertions (SVA)
- Functional coverage with cross and transition bins
- Automated regression and coverage merging
- Configurable transaction logging
- FST waveform generation

## Verification Results

Results for DATA_WIDTH=8 and DEPTH=16:

| Test | Result | Functional Coverage |
|---|---|---:|
| Random Test | PASS | 72.22% |
| Boundary Test | PASS | 69.44% |
| Merged Coverage | PASS | 100% |

All 27 functional coverage bins were covered across both tests.

A manual fault-injection experiment was performed by corrupting the
least significant bit of the FIFO read data. The scoreboard detected
the mismatches, and the automated regression reported a failure.

After restoring the original RTL, both tests passed again.

## Project Structure

```text
fifo_verification/
├── docs/       # Specification and verification plan
├── rtl/        # FIFO RTL implementation
├── tb/         # Interface, assertions and coverage model
│   └── uvm/    # UVM verification components and tests
├── Makefile
└── README.md
```

## Tools and Requirements

- SystemVerilog
- Accellera UVM 2020.3.1
- Verilator 5.054
- GNU Make and C++ toolchain
- Z3 constraint solver
- GTKWave (optional)

The UVM library location can be configured through `UVM_HOME`.

## Running the Tests

Run the random test:

```bash
make sim-uvm
```

Run the directed boundary test:

```bash
make sim-uvm TEST=fifo_boundary_test
```

Run with custom FIFO parameters:

```bash
make sim-uvm DATA_WIDTH=13 DEPTH=2
```

Run automated regression:

```bash
make regression
```

Enable detailed transaction logging:

```bash
make sim-uvm VERBOSITY=UVM_HIGH
```

Generate and view waveforms:

```bash
make sim-uvm TEST=fifo_boundary_test SIM_ARGS=+DUMP_WAVES
gtkwave obj_dir/uvm/fifo.fst
```

## Documentation

- [FIFO Specification](docs/fifo_spec.md)
- [Verification Plan](docs/verification_plan.md)
