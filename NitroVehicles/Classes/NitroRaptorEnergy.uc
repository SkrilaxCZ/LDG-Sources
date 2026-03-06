class NitroRaptorEnergy extends NitroRaptor;

static function StaticPrecache(LevelInfo L)
{
	L.AddPrecacheMaterial(Material'NitroVehicles_rc.Attack.BlendQARed');
  L.AddPrecacheMaterial(Material'NitroVehicles_rc.Attack.BlendQABlue');
	
	Super.StaticPrecache(L);
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Material'NitroVehicles_rc.Attack.BlendQARed');
  Level.AddPrecacheMaterial(Material'NitroVehicles_rc.Attack.BlendQABlue');
	
	Super.UpdatePrecacheMaterials();
}

simulated event TeamChanged()
{
  Super.TeamChanged();

  if (Team == 0 && RedSkin != None)
  	Skins[1] = RedSkin;
  else if (Team == 1 && BlueSkin != None)
  	Skins[1] = BlueSkin;

}

defaultproperties
{
	RanOverDamageType=class'DamTypeNitroRaptorEnergyRoadkill'
	CrushedDamageType=class'DamTypeNitroRaptorEnergyPancake'
	
	RedSkin=FinalBlend'NitroVehicles_rc.Attack.BlendQARed'
	BlueSkin=FinalBlend'NitroVehicles_rc.Attack.BlendQABlue'
	
	DriverWeapons(0)=(WeaponClass=class'NitroRaptorEnergyGun',WeaponBone=PlasmaGunAttachment);
	VehicleNameString="Quantum Raptor"
	VehiclePositionString="in a Quantum Raptor"
	
	bCanShield=True
	bCanRepair=True
	RepairsLeft=5
	ShieldsLeft=5	
	
	Health=700
	HealthMax=700
	
	NitroChargeRate=9
	NitroDischargeRate=30
	NitroActivationThreshold=25
	RepairCost=45
	ShieldCost=45
	
	MaxRiseForce=85.0
}