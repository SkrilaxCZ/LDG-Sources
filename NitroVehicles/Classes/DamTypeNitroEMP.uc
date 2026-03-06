//================================================================================
// DamTypeNitroEMP.
//================================================================================

class DamTypeNitroEMP extends VehicleDamageType;

defaultproperties
{
	DeathString="%k zapped %o with his deadly electromagnetic bolt."
	FemaleSuicide="%o zapped herself with her deadly electromagnetic bolt."
	MaleSuicide="%o zapped himself with his deadly electromagnetic bolt."
	VehicleDamageScaling=1.0
	VehicleMomentumScaling=1.0
  GibPerterbation=0.00
  bAlwaysSevers=true
  bDetonatesGoop=false
  bAlwaysGibs=false
	bDelayedDamage=true
	FlashFog=(X=700.00,Y=0.00,Z=0.00)
}
