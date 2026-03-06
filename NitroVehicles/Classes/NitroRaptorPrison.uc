class NitroRaptorPrison extends NitroRaptor;

event bool KDriverLeave( bool bForceLeave )
{
	if ( !bForceLeave)
		return false;

	return Super.KDriverLeave(bForceLeave);
}

//do nothing
function EjectDriver()
{
	//no way
	bEjectDriver = false;
}

defaultproperties
{
	VehiclePositionString="in a Prison Raptor"
	VehicleNameString="Prison Raptor"
	VehicleNotes[1]="Prison vehicle cannot be exited."
}