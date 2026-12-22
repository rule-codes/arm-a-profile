# arm-a-profile

Use this package when you need instructions that only ARM processors have: reading the generic timer's frequency and its physical and virtual counters, and the event instructions WFE, WFI, SEV and SEVL for low-power waiting between cores.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/arm-a-profile", branch: "main")`
- `.product(name: "ARM A Profile", package: "arm-a-profile")`

## Products

- `ARM A Profile` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ARM_A_Profile

- `ARM.A` (enum)
- `ARM.A.Profile` (enum)
- `ARM.A.Profile.Counter` (enum)
- `ARM.A.Profile.Counter.Frequency` (struct)
- `ARM.A.Profile.Counter.Value` (struct)
- `ARM.A.Profile.Crypto` (enum)
- `ARM.A.Profile.Event` (enum)
- `ARM.A.Profile.Event.Send` (struct)
- `ARM.A.Profile.Event.Wait` (struct)
- `ARM.A.Profile.Register` (enum)
- `ARM.A.Profile.Register.System` (struct)
- `ARM.A.Profile.Timestamp` (enum)
- `ARM.A.Profile.Timestamp.Read` (struct)
- `ARM.A.Profile.Vector` (enum)
