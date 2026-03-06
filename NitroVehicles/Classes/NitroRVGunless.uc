class NitroRVGunless extends NitroRV;

simulated function PreBeginPlay()
{
	// ._. ._. ._. ._. ._. ._. ._. ._. ._. ._. ._. ._. ._. ._. 
	DriverWeapons.Length = 0;
	Super.PreBeginPlay();
}

function VehicleFire(bool bWasAltFire)
{
	if (!bWasAltFire)
		ServerPlayHorn(0);
	else
		Super.VehicleFire(bWasAltFire);
}

defaultproperties
{
	RanOverDamageType=class'DamTypeNitroRVGunlessRoadkill'
	CrushedDamageType=class'DamTypeNitroRVGunlessPancake'
	
	VehicleNameString="Unarmed NitroScorpion"
	VehiclePositionString="in an Unarmed NitroScorpion"
}