# LDGVehicleTrials

This package contains support for vehicle trials. You begin by placing LDGVehicleTrialsMutator to the map and under LDG in properties set trial mode:
* LTM_None: no trials
* LTM_ShieldOnlyGun: disables shield gun primary fire, unless you enter arena
* LTM_TrialMode: full trial mode (players / vehicles have disabled collision), except in the arena

You can specify an arena zone, where trial rules are disabled (i.e. normal combat allowed). Place `LDGArenaTeleporter` to teleport from trial part of the map to arena part of the map.
If you specified ArenaMusic in `LDGVehicleTrialsMutator` it will play once player teleports to the arena. It is necessary that this arena is physically separate from the trial section of the map and you use `VehicleArenaZoneInfo` as a zone for the arena if you want to add regular vehicles.


## Configuration

For full trial mode you need to specify what vehicles are allowed to be used in trials. Add the configuration to your UT2004.ini file:

```
[LDGVehicleTrials.LDGVehicleTrialsMutator]
AllowedVehicles=NitroRVTrial
; Can specify up to 50 classes
;AllowedVehicles=... 
;AllowedVehicles=... 
```

These vehicles must implement specific support to disable karma collision on the client side in net play. They must contain this code:

```
simulated function PostNetBeginPlay()
{
	local LDGVehicleTrialsMutator T;
	
	Super.PostNetBeginPlay();
	
	foreach DynamicActors(class'LDGVehicleTrialsMutator', T)
	{
		T.CheckVehicleCollision(self);
		break;
	}
}
```
