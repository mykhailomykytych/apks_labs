# Результати синтезу spi_master

Синтез: Yosys; розміщення і трасування iCE40: nextpnr-ice40 (HX8K, CT256), обмеження такту 50 МГц.

| Ціль | LUT | Тригери (FF) | Carry | Fmax |
|---|---|---|---|---|
| Lattice iCE40 HX8K | 55 (SB_LUT4) | 47 (40 SB_DFFER + 1 SB_DFFES + 6 SB_DFFR) | 5 SB_CARRY | **173.67 МГц** (після трасування) |
| Xilinx Artix-7 (оцінка Yosys) | 46 (LUT2 9, LUT3 13, LUT4 5, LUT5 10, LUT6 9) | 47 (46 FDCE + 1 FDPE) | 3 CARRY4 | — |

Використання кристала iCE40 HX8K:
```
           ICESTORM_LC:    82/ 7680     1%
                 SB_IO:    28/  256    10%
                 SB_GB:     2/    8    25%
```

Порівняння з вимогами протоколу: системний такт 50 МГц, SCLK = 50 МГц / (2 · CLK_DIV) = 6.25 МГц.
Fmax 173.67 МГц перевищує потрібні 50 МГц у 3.5 раза; найбільша досяжна SCLK при CLK_DIV = 4:
173.67 / 8 ≈ 21.7 МГц, при мінімальному CLK_DIV = 2: ≈ 43.4 МГц.

Відтворення:
```bash
yosys synth/synth_ice40.ys
nextpnr-ice40 --hx8k --package ct256 --json synth/spi_master_ice40.json --freq 50
yosys synth/synth_xc7.ys
vivado -mode batch -source synth/vivado_synth.tcl   # якщо потрібен Vivado
```
