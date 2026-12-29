# Synchronous FIFO — Design Specification

## 1. Overview

The Synchronous FIFO (First-In, First-Out) is a parameterizable hardware buffer designed to temporarily store and transfer data between producer and consumer components operating within the same clock domain.

It accommodates temporary differences in data transfer rates while preserving the original order of the stored data. The FIFO provides status signals to support flow control and prevent overflow and underflow.

## 2. Parameters

| Parameter | Description | Default |
|---|---|---:|
| `DATA_WIDTH` | Width of each data entry in bits. | 8 |
| `DEPTH` | Maximum number of stored data entries. | 16 |

`DATA_WIDTH` must be a positive integer.

`DEPTH` must be a power of two and greater than or equal to 2.

## 3. Interface Signals

| Signal | Direction | Width | Description |
|---|---|---|---|
| `clk` | Input | 1 | System clock. |
| `rst` | Input | 1 | Active-high synchronous reset. |
| `wr_en` | Input | 1 | Write request. |
| `rd_en` | Input | 1 | Read request. |
| `data_in` | Input | DATA_WIDTH | Data to be written. |
| `data_out` | Output | DATA_WIDTH | Registered read data. |
| `full` | Output | 1 | Indicates that the FIFO is full. |
| `empty` | Output | 1 | Indicates that the FIFO is empty. |
| `rd_valid` | Output | 1 | Indicates valid read data on `data_out`. |

## 4. Functional Behavior

### 4.1 Operation Acceptance

All read and write operations are evaluated on the rising edge of `clk`, based on the FIFO status immediately before that edge, provided that reset is not asserted.

- A write request is accepted when `wr_en` is asserted and the FIFO is not full.
- A read request is accepted when `rd_en` is asserted and the FIFO is not empty.
- When simultaneous read and write requests occur:
    - If the FIFO is full, only the read is accepted.
    - If the FIFO is empty, only the write is accepted.
    - Otherwise, both operations are accepted.
- Write requests while full and read requests while empty are ignored.
- No bypass mechanism is supported.
- Accepted read operations return data in the original insertion order.

### 4.2 Read Output Behavior

- Upon an accepted read operation, `data_out` is updated with the oldest stored data entry and `rd_valid` is asserted.
- When reset is not asserted and no read operation is accepted,
`data_out` retains its previous value and `rd_valid` is deasserted.
- The consumer must only interpret `data_out` as valid when `rd_valid` is asserted.

### 4.3 Status Flags

- `full` is asserted when the number of stored entries equals `DEPTH`.
- `empty` is asserted when no entries are stored.
- Status flags reflect the current FIFO occupancy.
- Simultaneous accepted read and write operations do not change the FIFO occupancy.

### 4.4 Reset Behavior

- Reset is synchronous and active-high.
- Reset takes priority over read and write operations.
- All previously stored entries are logically discarded.
- `empty` is asserted.
- `full` is deasserted.
- `rd_valid` is deasserted.
- `data_out` is set to zero.
- Physical memory initialization is not required.
- Read and write requests are ignored while reset is asserted.
