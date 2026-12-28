# NitroVehicles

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

## Packages

* `NitroVehicles` - the vehicles and the `NitroVehiclesMut` mutator.
* [`NitroVehicles_rc`](../NitroVehicles_rc/README.md) - textures and sounds.
* [`NitroVehicles_ext`](../NitroVehicles_ext/README.md) - extra vehicle profiles (Nitro Atlas).
* [`NitroVehicles_trial`](../NitroVehicles_trial/README.md), [`NitroVehicles_trial_rc`](../NitroVehicles_trial_rc/README.md) - the trial vehicle for [LDGVehicleTrials](../LDGVehicleTrials/README.md).
