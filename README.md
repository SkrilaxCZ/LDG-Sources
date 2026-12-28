# LDG UT2004 Packages

This repository contains sources for mods written for and used on LDG.

### Nitro Vehicles

This mod contains Nitro Vehicles used in Racing / Assault to swap regular vehicles with vehicles with updated physics, nitro boost, ability to shield / repair and adds variants of standard vehicles with different skins / weapons or a HellBender that can transform from driven vehicle to flying vehicle. You do need to configure the mutator in a `NitroVehicles.ini` to setup the replacement. Typical setup would be:

```angular2html
[NitroVehicles.NitroVehiclesMut]
CustomVehicleProfileConfig=NitroVehicles_ext.NitroAtlas
VehicleReplacementConfig=(OldClassName="Onslaught.ONSWheeledCraft",NewClassName="NitroVehicles.NitroWheeledVehicle")
VehicleReplacementConfig=(OldClassName="Onslaught.ONSChopperCraft",NewClassName="NitroVehicles.NitroChopperVehicle")
VehicleReplacementConfig=(OldClassName="Onslaught.ONSPRV",NewClassName="NitroVehicles.NitroPRV")
VehicleReplacementConfig=(OldClassName="Onslaught.ONSRV",NewClassName="NitroVehicles.NitroRV")
VehicleReplacementConfig=(OldClassName="ScorpionType2.ScorpionType2",NewClassName="NitroVehicles.NitroRVMinigun")
VehicleReplacementConfig=(OldClassName="ScorpionType4.ScorpionT4Plasma",NewClassName="NitroVehicles.NitroRVPlasma")
VehicleReplacementConfig=(OldClassName="OnslaughtBP.ONSArtillery",NewClassName="NitroVehicles.NitroSPMA")
VehicleReplacementConfig=(OldClassName="OnslaughtFull.ONSGenericSD",NewClassName="NitroVehicles.NitroGenericSD")
VehicleReplacementConfig=(OldClassName="Onslaught.ONSAttackCraft",NewClassName="NitroVehicles.NitroRaptor")
MyLevelVehicleReplacementConfig=(OldClassName="myLevel.myScorpion",NewClassName="NitroVehicles.NitroRVGunless")
MyLevelVehicleReplacementConfig=(OldClassName="myLevel.myScorpion3",NewClassName="NitroVehicles.NitroRVGunless")
MyLevelVehicleReplacementConfig=(OldClassName="myLevel.myScorpion2",NewClassName="NitroVehicles.NitroRVMinigun")
MyLevelVehicleReplacementConfig=(OldClassName="myLevel.MyONSRV2",NewClassName="NitroVehicles.NitroRVPlasma")
MyLevelVehicleReplacementConfig=(OldClassName="myLevel.MyONSRV3",NewClassName="NitroVehicles.NitroRVShock")
MyLevelVehicleReplacementConfig=(OldClassName="myLevel.ONSLVR",NewClassName="NitroVehicles.NitroLVR")
```

where:
* `CustomVehicleProfileConfig` specifies if any vehicle has dedicated "user tuning" entry in the Nitro Vehicles tab
* `VehicleReplacementConfig` specifies class replacements from old, default, vehicles to Nitro Vehicles
* `MyLevelVehicleReplacementConfig` does the same but for vehicles embedded in the map itself.


### LDG Vehicle Trials

This package contains support for vehicle trials. You begin by placing LDGVehicleTrialsMutator to the map and under LDG in properties set trial mode:
* LTM_None: no trials
* LTM_ShieldOnlyGun: disables shield gun primary fire, unless you enter arena
* LTM_TrialMode: full trial mode (players / vehicles have disabled collision), except in the arena

You can specify an arena zone, where trial rules are disabled (i.e. normal combat allowed). Place `LDGArenaTeleporter` to teleport from trial part of the map to arena part of the map.
If you specified ArenaMusic in `LDGVehicleTrialsMutator` it will play once player teleports to the arena. It is necessary that this arena is physically separate from the trial section of the map and you use `VehicleArenaZoneInfo` as a zone for the arena if you want to add regular vehicles.


#### Configuration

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

### UT Comp

This is a lightweight version of UTComp which only implements visual features and doesn't contain voting or new net code. The client side settings is shared with `utcomp17a.u` so improve portability. 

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
```

Add `-bytehax` to UCC command line (otherwise you'll get an error about some members being private). The mods are built against UT2004 version 3374.

`NitroVehicles_ext` needs the Atlas vehicle and its content, included here in the game directory layout: `System/AtlasB1.u`, `Animations/ee_atlas_anm.ukx`, `StaticMeshes/ee_atlas_msh.usx`, `Sounds/ee_atlas_snd.uax` and `Textures/ee_atlas_gfx.utx`, `ee_atlas_plus.utx`, `ee_atlas_skn.utx`. Copy them into the matching game directories before compiling; servers and clients need them too.

`utcompldg` needs `System/utcompv17a-dev.u` at compile time. Back up your `System/utcompv17a.u`, copy `System/utcompv17a-dev.u` into the game's System directory as `utcompv17a.u` and compile using UCC. Once compiled, put back the original package.
