class NitroLVR extends NitroTWB;

static function StaticPrecache(LevelInfo L)
{
	L.AddPrecacheMaterial(Material'NitroVehicles_rc.LVR.FBLVRRed');
  L.AddPrecacheMaterial(Material'NitroVehicles_rc.LVR.FBLVRBlue');
	
	Super.StaticPrecache(L);
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Material'NitroVehicles_rc.LVR.FBLVRRed');
  Level.AddPrecacheMaterial(Material'NitroVehicles_rc.LVR.FBLVRBlue');
	
	Super.UpdatePrecacheMaterials();
}

defaultproperties
{
	RanOverDamageType=class'DamTypeNitroLVRRoadkill'
	CrushedDamageType=class'DamTypeNitroLVRPancake'
	
	PassengerWeapons(0)=(WeaponPawnClass=Class'NitroLVRSideGunPawn')
	PassengerWeapons(1)=(WeaponPawnClass=Class'NitroLVRRearGunPawn')
	RedSkin=FinalBlend'NitroVehicles_rc.LVR.FBLVRRed'
	BlueSkin=FinalBlend'NitroVehicles_rc.LVR.FBLVRBlue'
	DestructionEffectClass=Class'NitroLVRVehicleExplosionEffect'
	TPCamDistance=475.000000
	VehiclePositionString="in a Teamwork NitroLeveler"
	ObjectiveGetOutDist=750.000000
	VehicleNameString="Teamwork NitroLeveler"
	PlateFallbackName="NITROLVR"
	
	TransRatio=0.095
	NormalTorqueCurve=(Points=((InVal=0,OutVal=11.0),(InVal=200,OutVal=12.0),(InVal=1500,OutVal=13.5),(InVal=2450,OutVal=0.0),(InVal=4200,OutVal=0.0),(InVal=6000,OutVal=0.0)))
	NitroTorqueCurve=(Points=((InVal=0,OutVal=14.0),(InVal=200,OutVal=16.0),(InVal=1500,OutVal=18.0),(InVal=2450,OutVal=18.0),(InVal=4200,OutVal=12.0),(InVal=6000,OutVal=0.0)))
}
