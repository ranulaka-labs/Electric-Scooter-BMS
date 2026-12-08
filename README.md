# Electric Scooter Battery Management System
Model-based design and simulation in MATLAB/Simulink R2024b with Simscape battery modelling. An industry-inspired engineering prototype, not a hardware-certified BMS.

## Specifications
- 13S3P, 39 Molicel P45B cells; nominal pack voltage 46.8 V; model reference capacity 13.479 Ah (~631 Wh).
- 20 A continuous discharge, 35 A peak limit, 10 s peak duration; 5 A charging limit.
- 100 ms controller sample time; passive balancing on 13 series groups.

## Architecture
![Functional architecture](images/System_Architecture.png)

## Features
Hybrid SOC estimation (coulomb counting and rested OCV), automatic capacity/SOH estimation with validation and abort handling, voltage/current/thermal protection, dynamic discharge derating, passive balancing, proportional voltage-dependent charging taper and charging termination, Overview and Diagnostics dashboards.

## Results
The independent SOH and balancing screenshots are collected in `results/`. The test matrix in `results/Test_Results.csv` differentiates screenshot-supported results from developer-reported passes. All three basic integration modes were reported as passed; final dashboard screenshots and exact integration traces remain to be collected.

![Repeated SOH estimation](results/SOH_Repeated_Test.png)
![Balancing selection](results/Cell_Balancing_Test.png)

## Running the model (complete before publication)
Copy your current final SLX, matching battery library and parameter script, and final initialization script into `models/` and `scripts/`. Add the relevant directories to the MATLAB path, run the matching initialization scripts in their original order, open the final model and update the diagram (Ctrl+D). Keep its physical-model solver settings. Run idle (mode 0, 5 s), discharge (mode 1, 30 A demand, 15 s), and charging (mode 2, 5 s) from 50% SOC. Copy actual independent test SLX files into `tests/`. The `archive/` folder contains older recovered files, not the final release. Reconstructed SOH input profiles are in `scripts/`.

## Limitations and future work
Full physical charging taper and termination, actual balancing equalization and hysteresis, adaptive SOC feedback accuracy, comprehensive fault injection and hardware/HIL validation remain open. The artificial SOH test uses 40 A as an algorithm stimulus only, above the physical pack limit. Results do not establish automotive-grade safety.

## Documentation
See `docs/Technical_Report.pdf`, `docs/Validation_Report.pdf` and `CAPTURE_CHECKLIST.md`. Review and complete missing evidence before publishing.
