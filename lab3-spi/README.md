# Лабораторна робота №3 — SPI master на Verilog

| | |
|---|---|
| **Студент** | Микитич Михайло Васильович |
| **Група** | КІ-407 |
| **Варіант** | 12 — протокол **SPI**, мова **Verilog** |

## Структура
| Шлях | Призначення |
|---|---|
| `rtl/spi_master_tx.v` | Передавач: дільник частоти, генерація SCLK і SS_n, FSM, зсув MOSI, 4 режими CPOL/CPHA |
| `rtl/spi_master_rx.v` | Приймач: вибірка MISO за `sample_tick`, збирання слова, `rx_valid` |
| `rtl/spi_master.v` | Верхній модуль (Tx + Rx), повнодуплексний SPI master |
| `tb/tb_spi_master.v` | Самоперевірний тестбенч: CLK 50 МГц, RESET, поведінкова модель SPI slave, 6 слів × 4 режими |
| `sim/plot_waves.py` | Побудова PNG-осцилограм із VCD |
| `docs/fsm.md` | Діаграми станів передавача та приймача |
| `docs/waves/` | Осцилограми симуляції |

## Параметри
- `DATA_WIDTH = 8` — біт у кадрі (MSB first);
- `CLK_DIV = 4` — `F_SCLK = F_clk / (2·CLK_DIV)` = 50 МГц / 8 = **6.25 МГц**;
- режим SPI задається входами `cpol`, `cpha` (режими 0–3).

## Запуск симуляції
Потрібно: [Icarus Verilog](https://bleyer.org/icarus/) (у Windows під час встановлення поставити галочку
«Add executable folder(s) to the user PATH»; інсталятор містить і GTKWave). Python з `matplotlib` — необов'язково, лише для PNG.

### У VS Code
1. Відкрити корінь репозиторію у VS Code і встановити рекомендовані розширення
   (**Verilog-HDL/SystemVerilog** — підсвічування та перевірка коду, **VaporView** — перегляд осцилограм).
2. **Terminal → Run Task… → Lab3: SPI simulation** (або `Ctrl+Shift+P` → *Tasks: Run Test Task*).
3. Відкрити `lab3-spi/sim/tb_spi_master.vcd` — файл відкриється у VaporView; додати сигнали
   `clk`, `rst_n`, `start`, `tx_data`, `ss_n`, `sclk`, `mosi`, `miso`, `rx_valid`, `rx_data`, `busy`, `done`.

### У терміналі
```bash
./run_sim.sh        # Linux/macOS
run_sim.bat         # Windows
```
Очікуваний результат: `TEST PASSED: 57 checks, 0 errors`.
