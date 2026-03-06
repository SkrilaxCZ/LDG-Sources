class NitroSPMAGunless extends NitroSPMA;

function PreBeginPlay()
{
	// ._. ._. ._. ._. ._. ._. ._. ._. ._. ._. ._. ._. ._. ._. 
	DriverWeapons.Length = 0;
	PassengerWeapons.Length = 0;
	
	Super.PreBeginPlay();
}

function VehicleFire(bool bWasAltFire)
{
	ServerPlayHorn(0);
}

defaultproperties
{
	RanOverDamageType=class'DamTypeNitroSPMAGunlessRoadkill'
	CrushedDamageType=class'DamTypeNitroSPMAGunlessPancake'
	
	VehicleNameString="Unarmed NitroSPMA"
	VehiclePositionString="in an Unarmed NitroSPMA"
}