"""Synchronise the board with the schematic (same result as "Update PCB from Schematic").

* net names on the board get the schematic's root-sheet prefix: N_0 -> /N_0, FREE_4 -> /FREE_4;
* the Value field of every footprint is copied from its schematic symbol.

After this step the DRC with schematic parity reports no differences.
Usage: python tools/sync_schematic.py   (run from the lab2-pcb directory)
"""
import re
import sys
from pathlib import Path

SCH = Path("kicad/lab2_guid_pcb.kicad_sch")
PCB = Path("kicad/lab2_guid_pcb.kicad_pcb")


def schematic_values(text):
    """reference -> value of every placed symbol."""
    values = {}
    for m in re.finditer(r'\(property "Reference" "([A-Z]+\d+)".*?\n\s*\(property "Value" "([^"]*)"', text):
        values[m.group(1)] = m.group(2)
    return values


def main():
    values = schematic_values(SCH.read_text(encoding="utf-8"))
    pcb = PCB.read_text(encoding="utf-8")

    # 1. net names: add the "/" prefix used by the schematic
    pcb, n_nets = re.subn(r'\(net (\d+) "((?:N|FREE)_[0-9A-F])"\)', r'(net \1 "/\2")', pcb)

    # 2. footprint values: take them from the schematic
    def fix_footprint(block):
        ref = re.search(r'\(fp_text reference "([^"]+)"', block.group(0)).group(1)
        if ref not in values:
            return block.group(0)
        return re.sub(r'\(fp_text value "[^"]*"', f'(fp_text value "{values[ref]}"', block.group(0), count=1)

    pcb, n_fp = re.subn(r'\(footprint "[^"]+".*?(?=\n  \(footprint |\n  \(gr_|\n  \(segment |\n  \(via |\n\)\s*$)',
                        fix_footprint, pcb, flags=re.S)

    PCB.write_text(pcb, encoding="utf-8")
    print(f"nets renamed: {n_nets}, footprints checked: {n_fp}, values from schematic: {len(values)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
