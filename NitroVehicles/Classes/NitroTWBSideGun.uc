//=============================================================================
// NitroTWBBenderSideGun.
//=============================================================================
class NitroTWBSideGun extends ONSPRVSideGun;

simulated function int CheckPassengers()
{
	local int numPassengers, i;
	local ONSVehicle veh;
	
	numPassengers = 0;
	
	if (Owner == None || !Owner.IsA('ONSWeaponPawn') || ONSWeaponPawn(Owner).VehicleBase == None)
		return 0;
	
	veh = ONSWeaponPawn(Owner).VehicleBase;
	
	if (veh.Driver != None)
		numPassengers++;

	for (i = 0; i < veh.WeaponPawns.Length; i++)
	{
		if (veh.WeaponPawns[i] != None && veh.WeaponPawns[i].Driver != None)
			numPassengers++;
	}
	
	return numPassengers;
}

function Projectile SpawnProjectile(class<Projectile> ProjClass, bool bAltFire)
{
    local Projectile P;
    local ONSWeaponPawn WeaponPawn;
    local vector StartLocation, HitLocation, HitNormal, Extent;

    if (bDoOffsetTrace)
    {
       	Extent = ProjClass.default.CollisionRadius * vect(1,1,0);
        Extent.Z = ProjClass.default.CollisionHeight;
       	WeaponPawn = ONSWeaponPawn(Owner);
    	if (WeaponPawn != None && WeaponPawn.VehicleBase != None)
    	{
    		if (!WeaponPawn.VehicleBase.TraceThisActor(HitLocation, HitNormal, WeaponFireLocation, WeaponFireLocation + vector(WeaponFireRotation) * (WeaponPawn.VehicleBase.CollisionRadius * 1.5), Extent))
			StartLocation = HitLocation;
		else
			StartLocation = WeaponFireLocation + vector(WeaponFireRotation) * (ProjClass.default.CollisionRadius * 1.1);
	}
	else
	{
		if (!Owner.TraceThisActor(HitLocation, HitNormal, WeaponFireLocation, WeaponFireLocation + vector(WeaponFireRotation) * (Owner.CollisionRadius * 1.5), Extent))
			StartLocation = HitLocation;
		else
			StartLocation = WeaponFireLocation + vector(WeaponFireRotation) * (ProjClass.default.CollisionRadius * 1.1);
	}
    }
    else
    	StartLocation = WeaponFireLocation;

    P = spawn(ProjClass, self, , StartLocation, WeaponFireRotation);

    if (P != None)
    {
    	if (NitroTWBSkyMine(P) != None)
    		NitroTWBSkyMine(P).bWeakExplo = CheckPassengers() < 2;
    	
        if (bInheritVelocity)
            P.Velocity = Instigator.Velocity;

        FlashMuzzleFlash();

        // Play firing noise
        if (bAltFire)
        {
            if (bAmbientAltFireSound)
                AmbientSound = AltFireSoundClass;
            else
                PlayOwnedSound(AltFireSoundClass, SLOT_None, FireSoundVolume/255.0,, AltFireSoundRadius,, false);
        }
        else
        {
            if (bAmbientFireSound)
                AmbientSound = FireSoundClass;
            else
                PlayOwnedSound(FireSoundClass, SLOT_None, FireSoundVolume/255.0,, FireSoundRadius,, false);
        }
    }

    return P;
}

defaultproperties
{
	ProjectileClass=Class'NitroTWBSkyMine'
}
