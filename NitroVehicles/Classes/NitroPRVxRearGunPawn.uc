//=============================================================================
// NitroPRVxRearGunPawn.
//=============================================================================
class NitroPRVxRearGunPawn extends NitroPRVRearGunPawn;

var PlayerReplicationInfo LastPlayer;
var float LastPlayerTime;

replication
{
	reliable if (Role < Role_Authority)
		ServerNitroOn;
}

simulated exec function NitroOn()
{
	ServerNitroOn();
}
	
function ServerNitroOn()
{	
	// slap the driver out
	if (NitroPRVx(VehicleBase) != None)
		NitroPRVx(VehicleBase).SlapDriver(Driver);
}

defaultproperties
{
	TPCamDistance=450.000000
	VehiclePositionString="in a SoloBender's rear turret"
	VehicleNameString="SoloBender Rear Turret"
	GunClass=Class'NitroPRVxRearGun'
}
