@echo off
rem Compile and run the SPI master testbench with Icarus Verilog (Windows).
rem Usage: run_sim.bat   (or VS Code: Terminal - Run Task - "Lab3: SPI simulation")
setlocal
cd /d "%~dp0"

rem --- find Icarus Verilog: PATH first, then the default install folder ---
where iverilog >nul 2>nul
if not errorlevel 1 goto found
if exist "C:\iverilog\bin\iverilog.exe" set "PATH=%PATH%;C:\iverilog\bin;C:\iverilog\gtkwave\bin"
where iverilog >nul 2>nul
if not errorlevel 1 goto found
echo ERROR: Icarus Verilog was not found.
echo Install it from https://bleyer.org/icarus/ and tick "Add executable folder(s) to the user PATH",
echo then restart VS Code and run this script again.
exit /b 1

:found
echo == Compile
iverilog -g2012 -Wall -o sim\tb.vvp rtl\spi_master_tx.v rtl\spi_master_rx.v rtl\spi_master.v tb\tb_spi_master.v || exit /b 1
echo == Simulate
vvp -n sim\tb.vvp > sim\sim_result.txt
type sim\sim_result.txt
findstr /C:"TEST PASSED" sim\sim_result.txt >nul || exit /b 1

rem --- optional: PNG waveforms (needs Python with matplotlib) ---
python -c "import matplotlib" >nul 2>nul
if errorlevel 1 goto done
python sim\plot_waves.py sim\tb_spi_master.vcd docs\waves

:done
echo.
echo Waveforms: open sim\tb_spi_master.vcd in VS Code (VaporView) or GTKWave.
endlocal
