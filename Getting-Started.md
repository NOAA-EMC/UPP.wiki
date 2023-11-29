## Levels of Support

Four levels (or tiers) of support have been defined for Unified Forecast System (UFS) applications, and the UPP operates under this paradigm:

- Level 1 (Pre-configured): Prerequisite software libraries are pre-built and available in a central location; code builds; full testing of model.
- Level 2 (Configurable): Prerequisite libraries are not available in a centralized location but are expected to install successfully; code builds; full testing of model.
- Level 3 (Limited-test platforms): Libraries and code build on these systems, but there is limited testing of the model.
- Level 4 (Build-only platforms): Libraries and code build, but running the model is not tested.

Before running the UPP, users should determine which of the four levels of support is applicable to their system. Generally, Level 1 & 2 systems are restricted to those with access through NOAA and its affiliates. These systems are named (e.g., Hera, Hercules). 

Building and running UPP v11.0.0 has been tested and is supported on the following pre-configured platforms:
- Hera
- Orion
- Cheyenne (end of life: December 31, 2023)

Currently, UPP explicitly supports only Level 1 & 2 systems: 

Level 1 | Level 2 | Level 3 | Level 4
--------|---------|---------|---------
Hera    | None | Gaea     | Derecho
Orion   |      | Jet      | S4
Hercules |     | 

Support for Cheyenne (end of life: December 31, 2023) is being deprecated in favor of Derecho. 
EMC performs testing on WCOSS2 to ensure operational readiness; however, no community support is available on this machine. 
