# Prusa MK3S+ NOSE Bioprinter

## Project Overview

This repository documents the ongoing modification of a Prusa MK3S+ 3D printer into a syringe-based bioprinter using the **Nydus One Syringe Extruder (NOSE)** system.

The project is maintained as a resource for current and future Colorado School of Mines students working on the bioprinter. Its purpose is to preserve documentation, firmware modifications, G-code, troubleshooting information, and development progress so future teams can continue the project without starting from scratch.

## Project Status

**Status: Work in progress**

Current progress includes:

- Implementation of the reinforced NOSE mechanical design.
- Modification and successful compilation of Prusa MK3S+ firmware to permit cold extrusion.
- Initial syringe motor calibration and movement testing.
- Coordinated X/Y/E movement and tests using G-code.
- Initial biomaterial extrusion testing.

**Outstanding work:**

- Establish reliable, continuous biomaterial extrusion
- Calibrate extrusion settings for different materials and needle dimensions
- Validate nozzle positioning and printing consistency
- Confirmation of successful test prints

## Acknowledgements

This project builds upon previously published work and open-source software.

We acknowledge **Bessler et al. (2019)** for developing the original NOSE system, which established the foundational syringe extrusion design.

We also acknowledge **Valentin Christian Menzel (2024)** for developing the reinforced mechanical configuration used as the primary reference for our modified syringe extrusion assembly.

Finally, we acknowledge **Prusa Research and the contributors to Marlin firmware** for developing the open-source firmware upon which our software modifications are based.

The original hardware designs and software remain attributable to their respective authors. Our team's contributions consist of implementing, adapting, configuring, testing, and documenting these systems for continued student development.

## References

1. Bessler, N., Ogiermann, D., Buchholz, M. B., Santel, A., Heidenreich, J., Ahmmed, R., Zaehres, H., & Brand-Saberi, B. (2019). Nydus One Syringe Extruder (NOSE): A Prusa i3 3D printer conversion for bioprinting applications utilizing the FRESH-method. *HardwareX, 6*, Article e00069. https://doi.org/10.1016/j.ohx.2019.e00069

2. Menzel, V. C. (2024). *Additive manufacturing of polyaniline-based electrodes for energy storage and memristive devices* [Doctoral dissertation, The University of Edinburgh]. https://doi.org/10.7488/era/4310

3. Prusa Research. *Prusa-Firmware*. https://github.com/prusa3d/Prusa-Firmware

## Licensing

Modified Prusa firmware included in this repository is derived from software licensed under the GNU General Public License version 3 (GPL-3.0).

The original copyright notices and applicable licensing terms must be preserved. Students modifying or redistributing the firmware should maintain compliance with the GPL-3.0 license.

Academic publications and third-party mechanical designs referenced here remain the intellectual property of their respective rights holders and are subject to their applicable licenses or permissions.

## Notes for Future Contributors

Future student teams are encouraged to document changes to firmware, hardware, and printing procedures as the project progresses.

Please record successful and unsuccessful tests, update setup instructions when modifications are made, and clearly distinguish experimentally verified parameters from untested configurations.

**Safety:** The G-code and extrusion settings in this repository are experimental. Confirm mechanical clearance, syringe pressure, and motor movement before running modified printing commands.

## Additional Notes:
Initial project take-off developed by Val Marchitto, Jack Paoli, Mikaela Dodson, and Samantha Whisenand under Dr. Duncan Davis-Hall.
We wish luck to the biobuilders who will continue this project. Calibration is incomplete.  

# Simple flash instructions:

1. Connect printer using a USB-A to USB-B
2. Create build locally, build will create a .hex file
3. Open configuration in prusa
4. Press flash printer firmware, browse, select generated .hex file

# G-code Notes:
1. Requires Pronterface: https://github.com/kliment/Printrun/releases/tag/printrun-2.2.0
2. Connect using same USB
3. Select correct COM (can find in device manager, or, it's the COM that wasn't there before)
4. Choose baud rate 115200 
5. Upload .stl into prusa
6. Have prusa develop initial gcode
7. Open gcode and modify based on extrusion and movement tests before printing

# Initial printing parameters(adjust these as necessary):
1. Initial syringe fill: 2 mL 
2. Syringe radius: 0.8 cm 
3. Total nozzle length: 26 mm
4. Layer height: 0.06 mm 
5. Print speed: 20 mm/s 
6. Nozzle diameter: 0.15 mm 
7. Infill: 100%
8. Extrusion multiplier: 0.5
9. Retraction: Disabled 