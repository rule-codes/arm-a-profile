# arm-a-profile

Not affiliated with or endorsed by Arm.

Use this package when you need instructions that only ARM processors have: reading the generic timer's frequency and its physical and virtual counters, and the event instructions WFE, WFI, SEV and SEVL for low-power waiting between cores.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/arm-a-profile", branch: "main")`
- `.product(name: "ARM A Profile", package: "arm-a-profile")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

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

- `ARM.AProfile` (enum)
- `ARM.AProfile.Counter` (enum)
- `ARM.AProfile.Counter.Frequency` (struct)
- `ARM.AProfile.Counter.Value` (struct)
- `ARM.AProfile.Crypto` (enum)
- `ARM.AProfile.Event` (enum)
- `ARM.AProfile.Event.Send` (struct)
- `ARM.AProfile.Event.Wait` (struct)
- `ARM.AProfile.Register` (enum)
- `ARM.AProfile.Register.System` (struct)
- `ARM.AProfile.Timestamp` (enum)
- `ARM.AProfile.Timestamp.Read` (struct)
- `ARM.AProfile.Vector` (enum)
