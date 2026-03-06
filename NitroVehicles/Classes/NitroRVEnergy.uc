//===========================================================
// NitroRVEnergy
// Based on EONS Scorpion by Wail of Suicide
//===========================================================

class NitroRVEnergy extends NitroRV;

static function StaticPrecache(LevelInfo L)
{
	L.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinRedFB');
  L.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinBlueFB');
	L.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinGunRedFB');
  L.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinGunBlueFB');
	
	Super.StaticPrecache(L);
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinRedFB');
  Level.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinBlueFB');
  Level.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinGunRedFB');
  Level.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinGunBlueFB');
	
	Super.UpdatePrecacheMaterials();
}

defaultproperties
{
	RanOverDamageType=class'DamTypeNitroRVEnergyRoadkill'
	CrushedDamageType=class'DamTypeNitroRVEnergyPancake'
	
	RedSkin=FinalBlend'NitroVehicles_rc.SCORPION.NewSkinRedFB'
	BlueSkin=FinalBlend'NitroVehicles_rc.SCORPION.NewSkinBlueFB'
	
	VehicleNotes[1]="Quantum has Vampire Effect."
	
	DriverWeapons[0]=(WeaponClass=Class'NitroRVEnergyGun',WeaponBone="ChainGunAttachment")
	VehicleNameString="Quantum NitroScorpion"
	VehiclePositionString="in a Quantum NitroScorpion"
}