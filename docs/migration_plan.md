# Migration plan

- [ ] Copy existing APB/SPI interfaces into the matching VIP folders.
- [ ] Resolve duplicate legacy package/class names before enabling new filelists.
- [ ] Complete APB item/driver/monitor and add protocol checks.
- [ ] Complete SPI item/driver/monitor, including CPOL, CPHA, bit order, chip-select framing, and supported data widths.
- [ ] Connect monitor analysis ports to a DUT-level reference model and scoreboard.
- [ ] Add coverage for configuration combinations and protocol corner cases.
- [ ] Add a minimal smoke test and run compile + simulation on supported simulators.
- [ ] Retire legacy directories only after migration passes regression.

Placeholder drivers and monitors are not functional VIP implementations.
