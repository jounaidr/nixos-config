# Stormwind: settings outside Nix

BIOS/firmware changes and other machine settings the Nix config can't manage.
Newest first. Each entry: hardware, setting, how to change it, why.

## Motherboard

Gigabyte Z390 AORUS ULTRA, BIOS F8 (06/05/2019).
Enter setup: tap `Del` at the Gigabyte logo; `F2` toggles Easy/Advanced mode.

## RAM: XMP Profile 1 (2133 → 3200 MT/s)

- **Hardware:** Corsair Vengeance RGB Pro, 16GB (2×8GB) DDR4, part `CMW16GX4M2C3200C16` (on the module sticker).
- **Setting:** Extreme Memory Profile (X.M.P.): Disabled → **Profile 1**.
  - Stock (JEDEC): 2133 MT/s, CL15, 1.2V.
  - XMP Profile 1: 3200 MT/s, CL16-18-18-36, 1.35V.
- **How:** BIOS → Advanced Mode → M.I.T. → Advanced Memory Settings → Extreme Memory Profile (X.M.P.) → Profile 1. Save and exit (`F10`). The memory speed shown should change from 2133 to 3200.
- **Benefit:**
  - Theoretical bandwidth: +50%, from 34 to 51 GB/s in dual channel.
  - Memory latency: about 14 ns down to about 10 ns.
  - Biggest effect in CPU-bound games: higher and steadier frame rates, fewer stutters.
- **Check from Linux:** `nix shell nixpkgs#dmidecode -c sudo dmidecode -t memory | grep -i speed` should show `Configured Memory Speed: 3200 MT/s`.
- **Undo:** set X.M.P. back to Disabled. A BIOS update or CMOS reset also turns it off, so re-apply after either.
