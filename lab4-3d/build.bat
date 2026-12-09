@echo off
rem Render digit7.scad with OpenSCAD: STL for the slicer and PNG previews for the report.
setlocal
cd /d "%~dp0"

set "OSC="
where openscad >nul 2>nul && set "OSC=openscad"
if not defined OSC if exist "C:\Program Files\OpenSCAD\openscad.exe" set "OSC=C:\Program Files\OpenSCAD\openscad.exe"
if not defined OSC if exist "C:\Program Files (x86)\OpenSCAD\openscad.exe" set "OSC=C:\Program Files (x86)\OpenSCAD\openscad.exe"
if not defined OSC if exist "E:\openscad\openscad.exe" set "OSC=E:\openscad\openscad.exe"
if not defined OSC (
  echo ERROR: OpenSCAD was not found. Install it from https://openscad.org/downloads.html
  exit /b 1
)

if not exist out mkdir out
echo == STL
"%OSC%" -o out\digit7.stl digit7.scad || exit /b 1
echo == PNG previews
"%OSC%" -o out\digit7_top.png   --render --imgsize=1600,1600 --viewall --autocenter --projection=o --camera=0,0,0,0,0,0,0 digit7.scad
"%OSC%" -o out\digit7_iso.png   --render --imgsize=1600,1200 --viewall --autocenter --camera=0,0,0,50,0,20,0 digit7.scad
"%OSC%" -o out\digit7_back.png  --render --imgsize=1600,1600 --viewall --autocenter --projection=o --camera=0,0,0,180,0,0,0 digit7.scad
echo DONE: out\digit7.stl
endlocal
