# arm-a-profile

Use this package when you need instructions that only ARM processors have: reading the generic timer's frequency and its physical and virtual counters, and the event instructions WFE, WFI, SEV and SEVL for low-power waiting between cores. Start from `ARM.A.Profile.Register`, `ARM.A.Profile.Timestamp` or `ARM.A.Profile.Event`. For portable primitives such as barriers, spin hints and plain timestamp reads, use `CPU` from cpu, which this package re-exports. On x86, use intel-sdm.

## Laws

- The package builds on every architecture. Off ARM, `ARM.A.Profile.Register.frequency()`, `ARM.A.Profile.Register.physical()`, `ARM.A.Profile.Register.virtual()` and `ARM.A.Profile.Timestamp.Read.physical()` return 0, and `ARM.A.Profile.Event.Wait` and `ARM.A.Profile.Event.Send` do nothing.
- Counter reads issue no barrier, so the processor may read the counter earlier or later than the code around the call.
- An `ARM.A.Profile.Counter.Frequency` or `ARM.A.Profile.Counter.Value` serializes as its eight raw bytes.
