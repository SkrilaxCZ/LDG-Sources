//================================================================================
// DamTypeNitroRVEnergy.
//================================================================================

class DamTypeNitroRVEnergy extends VehicleDamageType;

defaultproperties
{
	VehicleClass=Class'NitroRVEnergy'
	DeathString="%k scrambled %o's neurons with an electromagnetized quantum ball."
	FemaleSuicide="%o scrambled her own brains."
	MaleSuicide="%o scrambled his own brains."
	VehicleDamageScaling=0.8
	VehicleMomentumScaling=1.0
  GibPerterbation=0.25
  bAlwaysSevers=true
  bDetonatesGoop=true
  bAlwaysGibs=true
	bDelayedDamage=True
	FlashFog=(X=700.00,Y=0.00,Z=0.00)
}
