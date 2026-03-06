//=============================================================================
// NitroPRVRacingSideGunPawn.
//=============================================================================
class NitroPRVRacingSideGunPawn extends NitroHBSideGunPawn;

function bool TryToDrive(Pawn P)
{
	return false; //just for the look :D
}



function AdjustDriverDamage(out int Damage, Pawn InstigatedBy, Vector HitLocation, out Vector Momentum, class<DamageType> DamageType)
{	
	Damage = 0;
}

defaultproperties
{
	VehiclePositionString="in an RacingBender's side turret"
}
