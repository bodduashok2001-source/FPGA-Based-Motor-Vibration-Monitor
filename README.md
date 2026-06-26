# FPGA-Based Real-Time Motor Vibration Monitoring with RMS Fault Detection

A hardware-accelerated vibration monitoring system implemented entirely in FPGA programmable logic for real-time motor condition monitoring. The design continuously computes the RMS value of vibration samples using DSP blocks, detects sustained abnormal conditions through an FSM-based alarm controller, and preserves pre-fault data using a circular BRAM buffer with trigger-based capture.

---

## Engineering Problem

Early bearing wear and mechanical imbalance in industrial motors typically appear as a gradual increase in vibration before complete failure. Software-based monitoring solutions introduce latency and operating system overhead, making them less suitable for deterministic real-time detection.

This project implements a complete FPGA hardware pipeline that performs vibration analysis, fault detection, and pre-event capture without requiring an embedded processor.

---

## Key Highlights

* RTL design implemented in **Verilog HDL**
* Continuous vibration sample acquisition at **4 kSPS**
* Hardware-optimized RMS computation using **DSP48** blocks
* 256-sample sliding window accumulation
* Circular BRAM buffer for continuous data logging
* FSM-based warning and alarm generation
* Pre-trigger capture for fault analysis
* Runtime verification using **Xilinx ILA** and **VIO**
* Fully implemented and validated on **ZedBoard**

---

## Hardware Architecture

```text
Vibration Samples
        │
        ▼
Stimulus BRAM
        │
        ▼
Sample Generator
        │
        ▼
RMS Datapath
(DSP48 Pipeline)
        │
        ▼
Threshold Comparator
        │
        ▼
Alarm FSM
        │
        ▼
Capture Controller
        │
        ▼
Circular BRAM
        │
        ▼
ILA / VIO
```

---

## Technical Skills Demonstrated

* RTL Design (Verilog)
* FPGA Design Flow
* DSP48-Based Arithmetic
* RMS Signal Processing
* Finite State Machine Design
* Block RAM Integration
* Circular Buffer Design
* Hardware Debugging using ILA & VIO
* Timing Closure
* Hardware Validation on ZedBoard
* Vivado IP Integration

---

## Hardware Validation

The design was successfully synthesized, implemented, and validated on Xilinx ZedBoard.

Validation included:

* BRAM playback verification
* Circular buffer wrap-around and freeze operation
* RMS datapath verification
* FSM state transition validation
* Alarm and warning generation
* Trigger-based waveform capture using ILA
* Runtime threshold and dwell tuning using VIO
* LED-based hardware status indication

Simulation and hardware execution produced matching results.

---

## Tools & Technologies

* Verilog HDL
* Xilinx Vivado
* DSP48E1
* Block Memory Generator
* Integrated Logic Analyzer (ILA)
* Virtual Input Output (VIO)
* ZedBoard FPGA

---

## Applications

* Predictive Maintenance
* Industrial Motor Monitoring
* Condition-Based Maintenance
* Real-Time Signal Processing
* FPGA-Based Edge Monitoring
* Industrial Automation

---

## Future Enhancements

* Integration with real accelerometer sensors
* FFT-based frequency-domain analysis
* AXI4-Stream interface
* UART/Ethernet telemetry
* SD card event logging
* Adaptive fault thresholds

---

**Keywords:** FPGA • Verilog • RTL Design • DSP48 • RMS Processing • Embedded Systems • Digital Design • Predictive Maintenance • Industrial Automation • Hardware Debugging • ZedBoard
