class NitroRVEMP extends NitroRV;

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
	RanOverDamageType=class'DamTypeNitroRVEMPRoadkill'
	CrushedDamageType=class'DamTypeNitroRVEMPPancake'
	
	RedSkin=FinalBlend'NitroVehicles_rc.SCORPION.NewSkinRedFB'
	BlueSkin=FinalBlend'NitroVehicles_rc.SCORPION.NewSkinBlueFB'
		
	DriverWeapons[0]=(WeaponClass=Class'NitroRVEMPGun',WeaponBone="ChainGunAttachment")
	VehicleNameString="EMP NitroScorpion"
	VehiclePositionString="in an EMP NitroScorpion"
		
	VehicleNotes[1]="Firing weapon costs nitro."	
	
	TransRatio=0.15
	
	bCanShield=true
	bToggleableShield=true
	ShieldDuration=8.0
	ShieldMinVelToCharge=600
	
	ChangeUpPoint=2200
	NitroMinVelToCharge=600
}