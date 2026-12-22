# Verification implementation roadmap

The repository now uses one package and build path for each architectural layer. Remaining work is functional verification work:

- [ ] Complete APB setup/access driving, response handling, and monitor publication.
- [ ] Complete SPI master/slave driving and monitoring for supported modes and framing.
- [ ] Add a reference model and compare APB programming against observed SPI transfers.
- [ ] Add interrupt observation and checking to the controller environment.
- [ ] Add directed tests for reset, APB register access, master/slave transfers, divider behavior, and IRQ clear.
- [ ] Add constrained-random traffic and functional coverage after directed tests pass.
- [ ] Run regressions on each supported simulator.

Drivers and monitors are currently structural skeletons. Compile success alone does not validate protocol behavior.
