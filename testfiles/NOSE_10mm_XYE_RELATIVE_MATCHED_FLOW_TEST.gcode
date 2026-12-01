; NOSE / PRUSA MK3S+ — 10mm XY+E coordinated line (same provisional M flow)
; USER-VERIFIED MODES: G91, M83; combined G1 X... E... F...
; RUN WITH SYRINGE ONLY WHEN safely primed and positioned, with print Z verified.
; Flow still experimental (0.05uL/mm). DO NOT substitute the unloaded test E-0.1.
G21
M17 E
M302 S0
M92 E25600
M203 X1 Y1 E0.2
G91
M83
G92 E0
G1 X+10.0000 Y+0.0000 E-0.00024868 F30
M400
G90
M83
G92 E0
; Expected modeled displacement 0.500uL, not verified ejected volume.
; END
