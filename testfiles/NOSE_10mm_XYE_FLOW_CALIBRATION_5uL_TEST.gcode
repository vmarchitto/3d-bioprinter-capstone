; NOSE / Modified Prusa MK3S+ -- 10 mm XY+E deposition test (5 uL MODELLED displacement)
; TEST ONLY, NOT FLOW CALIBRATED -- NOT A VALIDATED PRINT PROFILE
; Based on the previous 10 mm test: X moved, no visible syringe motion and no goo.
; Direction proven on this printer: NEGATIVE E advances press down.
; WARNING: the 0.15 mm needle may clog with thick ink. Do not force a blockage.
; Only run after manual priming to steady extrusion, with loaded syringe correctly mounted
; and correct needle height and 10 mm of unobstructed X travel verified.
; No auto homing, Z movement, heating, pressure-release or automatic prime.
; Do NOT run with another job paused or with build plate/needle obstructed.
; This test travels X +10mm from its CURRENT location; does not return home.
G21 ; coordinates in millimeters (firmware E coordinate uses Menzel scaling)
M17 E ; energize extrusion motor
M302 S0 ; allow cold extrusion
M92 E25600 ; printer-tested Menzel settings
M203 X1 Y1 E0.2 ; limit axis feedrates
G91 ; relative X/Y/Z moves
M83 ; relative extrusion (negative advances press in this setup)
G92 E0 ; reset E coordinate, no physical movement
; Print 10mm line; THEORETICAL piston displacement 0.024868mm = 5.0uL.
G1 X+10.0000 Y+0.0000 E-0.00248680 F30 ; SYNCHRONIZED movement -- 0.5mm/s
M400 ; wait for both axis moves to complete
G90 ; restore absolute X/Y/Z
M83 ; keep E relative (for manual small moves after print)
G92 E0 ; only reset E coordinate; NOT the plunger position
; STOP if the press/adapter bends, motor clicks, syringe leaks or flow stalls.
; If NO ink appears, DO NOT repeatedly advance for pressure; inspect blockage/prime.
; END
