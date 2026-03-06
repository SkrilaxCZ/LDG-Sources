class NitroRVGunlessB extends NitroRVGunless;

static function StaticPrecache(LevelInfo L)
{
	L.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinRedFB');
  L.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinBlueFB');
	
	Super.StaticPrecache(L);
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinRedFB');
  Level.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinBlueFB');
	
	Super.UpdatePrecacheMaterials();
}

defaultproperties
{
	RedSkin=FinalBlend'NitroVehicles_rc.SCORPION.NewSkinRedFB'
	BlueSkin=FinalBlend'NitroVehicles_rc.SCORPION.NewSkinBlueFB'
}