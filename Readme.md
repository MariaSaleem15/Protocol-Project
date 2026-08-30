# AXI DMA Engine

## Overview

This project implements a **DMA-based data transfer system using the AMBA AXI protocol**.

The design allows data to be transferred between memory locations without requiring the processor to control every individual data transfer. The DMA Controller manages the transfer while the AXI interface handles communication between the master, interconnect, and slave.

The project is organized into four main RTL modules:

* `DMA\_Controller`
* `AXI\_Full\_Master`
* `AXI\_Interconnect`
* `AXI\_Full\_Slave`

The design also includes dedicated testbenches for verifying the AXI interface and the complete DMA operation.



## Architecture


                    +-------------------+
                    |   DMA Controller  |
                    +---------+---------+
                              |
                       Read / Write
                         Requests
                              |
                              v
                    +-------------------+
                    |  AXI Full Master  |
                    +---------+---------+
                              |
                              | AXI
                              v
                    +-------------------+
                    | AXI Interconnect  |
                    +---------+---------+
                              |
                              v
                    +-------------------+
                    |   AXI Full Slave  |
                    +---------+---------+
                              |
                              v
                           Memory


The data transfer follows this general sequence:


Source Memory
      |
      | AXI Read
      v
DMA Internal Buffer
      |
      | AXI Write
      v
Destination Memory




## Main Modules

### 1\. DMA Controller

**File:** `DMA\_Controller.v`

The DMA Controller manages the complete transfer operation.

Its main responsibilities are:

* Receive DMA configuration information.
* Start the transfer.
* Generate read requests.
* Receive data from the AXI master.
* Store transferred data in the internal buffer.
* Generate write requests.
* Send buffered data to the destination.
* Monitor transfer completion.
* Indicate `busy`, `done`, and error status.

The controller uses an FSM to control the different stages of the DMA operation.



### 2\. AXI Full Master

**File:** `AXI\_Full\_Master.v`

The AXI Full Master converts DMA read and write requests into AXI transactions.

It handles the AXI channels:


Read:
AR  - Read Address
R   - Read Data

Write:
AW  - Write Address
W   - Write Data
B   - Write Response


The AXI `VALID` and `READY` handshake signals are used to control data transfers.

For read transactions, `RLAST` identifies the final read beat.

For write transactions, `WLAST` identifies the final write beat.



### 3\. AXI Interconnect

**File:** `AXI\_Interconnect.v`

The AXI Interconnect connects the AXI Master and AXI Slave.

The current architecture contains one AXI master and one AXI slave, so the interconnect directly routes the AXI channels between them.


AXI Master
    |
    v
AXI Interconnect
    |
    v
AXI Slave


No arbitration is required for the current single-master architecture.



### 4\. AXI Full Slave

**File:** `AXI\_Full\_Slave.v`

The AXI Full Slave provides the memory-side interface.

It:

* Accepts AXI read requests.
* Returns read data.
* Accepts AXI write requests.
* Stores write data into memory.
* Generates AXI write responses.
* Handles AXI burst transfers.

The slave contains the memory used during simulation to demonstrate the DMA data transfer.



## FSM Operation

The DMA Controller follows a sequential read-transfer-write process:


IDLE
  |
  v
READ\_START
  |
  v
READ\_WAIT
  |
  | RLAST
  v
WRITE\_START
  |
  v
WRITE\_DATA
  |
  | WLAST
  v
WRITE\_WAIT
  |
  | Write Response
  v
NEXT
  |
  +------ More Data ------> READ\_START
  |
  | Transfer Complete
  v
DONE
  |
  v
IDLE


The AXI Master independently controls the AXI read and write transactions.



## AXI Read Operation

The read operation begins when the DMA Controller requests data from the source address.

The AXI Master generates the read address through the AXI read-address channel:


ARVALID
ARREADY


After the address handshake, the slave returns the requested data through:


RVALID
RREADY
RDATA


The final data beat is indicated by:


RLAST


The received data is then made available to the DMA Controller.



## AXI Write Operation

After receiving the source data, the DMA Controller initiates the write operation.

The AXI Master first sends the destination address using:


AWVALID
AWREADY


The data is then transferred using:


WVALID
WREADY
WDATA


The final write beat is indicated by:


WLAST


After the write operation, the slave generates a response using:


BVALID
BREADY
BRESP
```

Once the response is received, the DMA Controller can continue with the next transfer or indicate completion.



## Verification

Two testbenches are included in the project.

### AXI Testbench

**File:** `tb\_axi\_dma.v`

This testbench verifies the AXI Master, AXI Slave, and AXI Interconnect.

It checks AXI read and write transactions with different transfer lengths and verifies the transferred memory data.

### Complete Project Testbench

**File:** `tb\_project.v`

This testbench verifies the complete DMA system.

The test sequence is:


Configure DMA
     |
     v
Start DMA
     |
     v
Read Source Data
     |
     v
Store Data in DMA Buffer
     |
     v
Write Data to Destination
     |
     v
Check Destination Memory
     |
     v
DMA Complete


The main verification criterion is that the destination memory contains the same data as the source memory after the DMA transfer.



## Project Files


AMBA-AXI/
│
├── AXI\_Full\_Master.v
├── AXI\_Full\_Slave.v
├── AXI\_Interconnect.v
├── DMA\_Controller.v
│
├── tb\_axi\_dma.v
└── tb\_project.v


## Applications

A DMA architecture such as this can be used as a basic model for systems requiring efficient data movement, including:

* Memory-to-memory transfers.
* Peripheral data transfers.
* High-speed data movement.
* Embedded systems.
* SoC interconnect systems.
* FPGA-based hardware accelerators.



## Tools

The project is intended for RTL simulation using:

* **Verilog HDL**
* **QuestaSim / ModelSim**
* **AMBA AXI protocol**



## Conclusion

This project demonstrates the implementation of a DMA-based data transfer system using the AMBA AXI protocol. The DMA Controller manages the transfer while the AXI Full Master, Interconnect, and Slave provide the communication and memory-access path.

The testbenches verify both the AXI interface and the complete DMA data-transfer operation, providing a functional demonstration of an AXI-based DMA architecture.

