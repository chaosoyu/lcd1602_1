# Minimal Quartus II Project Template

This is a minimal, buildable Quartus II project layout.

## Files
- `quartus_min_template.qpf` — Project file (open this in Quartus).
- `lcd1602_min.qsf` — Project settings (family/device/top, search paths, files).
- `src/core/top_stub.vhd` — Minimal top-level entity (`top_stub`) so the project compiles.
- `src/pkg/common_pkg.vhd` — Example package placeholder.
- `tb/` — Reserved for testbenches (do not add to Quartus synthesis project).

## How to use
1. Open `quartus_min_template.qpf` in Quartus.
2. **Edit the device** in `lcd1602_min.qsf`:
   ```tcl
   set_global_assignment -name FAMILY "<Your Family>"
   set_global_assignment -name DEVICE <Your Device Part>
   ```
   Examples:
   - Cyclone IV E / EP4CE6E22C8
   - Cyclone V / 5CSEMA5F31C6
   - MAX 10 / 10M50DAF484C7G
3. (Optional) Rename `top_stub` and update:
   ```tcl
   set_global_assignment -name TOP_LEVEL_ENTITY <your_top_name>
   set_global_assignment -name VHDL_FILE src/core/<your_top_name>.vhd
   ```
4. Put your RTL under `src/` (you can add more subfolders) and add them to the project
   via **Project → Add/Remove Files in Project**, or keep using `SEARCH_PATH` and list files.
5. Keep testbenches in `tb/` and use your simulator scripts (ModelSim/GHDL). Do not add TB files
   to the Quartus synthesis project.

## Notes
- The template uses VHDL-2008 by default.
- Quartus will regenerate timestamps/versions inside `.qpf/.qsf` as needed.
- You can duplicate this folder for new projects and just edit the `.qsf` fields.
