# LDGObjects

Map actors for Assault and Race maps. Place them in UnrealEd after loading `LDGObjects.u` in the Actor Class browser (File > Open Package). A map using them depends on `LDGObjects.u`, so servers must have it installed (and in `ServerPackages` if clients have to download it).

## Assault

* `LDGNoRandomTeams` (Actor) - by default the first attacking team is random. Place it to fix it: `bRedAttacksFirst` (LDG) chooses red or blue. Read by the [LDGGamePublic](../LDGGamePublic/README.md) game types.
* `AS_OverrideTimeLimit` (Actor) - sets the round time limit to `MyTimeLimit` minutes for this map, overriding the server setting.
* `ASIncreaseHPVehicleFactory` (ASVehicleFactory) - spawns vehicles with `IncreaseHealthRate` extra health.
* `ASTaggedVehicleFactory` (ASVehicleFactory) - spawns the vehicle class mapped to its `VehicleTypeTag` in `LDGObjects.ini` (see below) instead of its `VehicleClass`, so the server decides which vehicle a tag means.
* `KarmaTopSpeedLimitVolume` (PhysicsVolume) - limits the top speed of Karma vehicles inside it to `KMaxSpeed` (default 2500) and restores it when they leave.

## Race

Used by the `LDGRace` game type of [LDGGamePublic](../LDGGamePublic/README.md).

* `LDGRaceProxObjective` (ProximityObjective), `LDGRaceDestroyableObjective_SM` (DestroyableObjective_SM), `LDGTriggeredObjective` (TriggeredObjective) - Race objectives. `bAllowRespawnToBase` makes completing it open a new spawn area, `bRenderObjective` hides it from the HUD when false. The proximity and destroyable ones take a `VehicleTypeTag`: only that vehicle type (from `LDGObjects.ini`) can complete them. The destroyable one can also be made immune to damage types (`ResistantTo`) and ignore hits under `MinDamage`.
* `RACE_Checkpoint` (Volume) - a checkpoint. Set `Position` (0 for the first, increasing along the track) and `ResetActor` (an actor, e.g. `RACE_RestartSpot`, where players who fall behind are put back). A player who skips a checkpoint, or touches one in the `AS_Reject` state, is teleported back to their last checkpoint. `EnabledOnObjectiveTag` / `DisabledOnObjectiveTag` switch it on or off when that objective is completed. Flying vehicles and hovercraft are ignored.
* `RACE_RestartSpot` (Keypoint) - a directional marker for a checkpoint's `ResetActor`.
* `RACE_PreFinishVolume` (Volume) - when the first driver enters it, players vote whether to end the map or continue; `TimeExtensionsMinutes` is the time added if they continue.
* `RACE_ExtendTimeLimit` (Actor) - when triggered (outside the practice round), adds `ExtraTimeLimit` minutes to the round.

## Vehicle tags

Map a tag to a vehicle class in `System/LDGObjects.ini`:

```
[LDGObjects.VehicleTags]
VTags=(TypeTag="Scorpion",TypeClass="NitroVehicles.NitroRV")
VTags=(TypeTag="Bender",TypeClass="NitroVehicles.NitroPRV")
```

A factory or objective whose tag is not listed keeps its default class (the factory logs a warning).
