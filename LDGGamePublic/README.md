# LDGGamePublic

The Assault and Race game types used on LDG, with their HUDs, scoreboards and UTComp integration.

* `LDGGamePublic.LDGAssault` - Assault with fixed objective scores (the points of an objective are shared between its contributors) and optional fixed first attacking team (`LDGNoRandomTeams` from [LDGObjects](../LDGObjects/README.md)).
* `LDGGamePublic.LDGRace` - Race: both teams attack the same objectives simultaneously. Supports the checkpoints, restart spots, pre-finish map-end voting and time extensions from [LDGObjects](../LDGObjects/README.md), and the trials of [LDGVehicleTrials](../LDGVehicleTrials/README.md).
* `LDGGamePublic.MutUTCompLDG` - UTComp for these game types (HUDs, scoreboards, kill tracking). Add it as a mutator; it requires [utcompldg](../utcompldg/README.md).

## Setup

Requires `LDGObjects`, `utcompldg` and `utcompv17a` installed. Add the packages to `ServerPackages`:

```
[Engine.GameEngine]
ServerPackages=LDGObjects
ServerPackages=utcompldg
ServerPackages=LDGGamePublic
```

Start the server with the game type and the mutator:

```
ucc server AS-YourMap?game=LDGGamePublic.LDGAssault?mutator=LDGGamePublic.MutUTCompLDG
ucc server RACE-YourMap?game=LDGGamePublic.LDGRace?mutator=LDGGamePublic.MutUTCompLDG
```

The map lists are `LDGGamePublic.LDGAssaultMapList` and `LDGGamePublic.LDGRaceMapList`.
