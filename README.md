# LDG UT2004 Packages

This repository contains sources for mods written for and used on LDG.

| Package | Description |
|:--|:--|
| [NitroVehicles](NitroVehicles/README.md) | Vehicles with updated physics, nitro boost, shield and repair, plus vehicle variants |
| [NitroVehicles_rc](NitroVehicles_rc/README.md) | Resources of NitroVehicles |
| [NitroVehicles_ext](NitroVehicles_ext/README.md) | Nitro Atlas |
| [NitroVehicles_trial](NitroVehicles_trial/README.md) | Trial vehicle |
| [NitroVehicles_trial_rc](NitroVehicles_trial_rc/README.md) | Resources of NitroVehicles_trial |
| [LDGVehicleTrials](LDGVehicleTrials/README.md) | Vehicle trials with an optional combat arena |
| [utcompldg](utcompldg/README.md) | Lightweight, visual-only UTComp |
| [LDGObjects](LDGObjects/README.md) | Map actors for Assault and Race |
| [LDGGamePublic](LDGGamePublic/README.md) | LDG Assault and Race game types |

## Compilation

To compile the mods, simply add all packages to EditPackages:

```
EditPackages=NitroVehicles_rc
EditPackages=NitroVehicles
EditPackages=NitroVehicles_ext
EditPackages=LDGVehicleTrials
EditPackages=NitroVehicles_trial_rc
EditPackages=NitroVehicles_trial
EditPackages=utcompldg
EditPackages=LDGObjects
EditPackages=LDGGamePublic
```

Add `-bytehax` to UCC command line (otherwise you'll get an error about some members being private). The mods are built against UT2004 version 3374.

`NitroVehicles_ext` needs the Atlas vehicle packages included here (see [its README](NitroVehicles_ext/README.md)); copy them into the matching game directories before compiling.

`utcompldg` and `LDGGamePublic` need `System/utcompv17a-dev.u` at compile time. Back up your `System/utcompv17a.u`, copy `System/utcompv17a-dev.u` into the game's System directory as `utcompv17a.u` and compile using UCC. Once compiled, put back the original package.
