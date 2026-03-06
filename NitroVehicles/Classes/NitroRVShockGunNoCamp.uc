//=============================================================================
// NitroRVShockGunNoCamp.
//=============================================================================
class NitroRVShockGunNoCamp extends NitroRVShockGun;

var InterpCurve DamageCurve;
var InterpCurve MomentumCurve;
var float NitroConsumption;

simulated function Tick(float deltaTime)
{
	local NitroVehicle ScorpOwner;
	
	Super.Tick(deltaTime);

	if (bActive && Owner != None && Owner.IsA('NitroVehicle'))
	{
  	ScorpOwner = NitroVehicle(Owner);
  	ScorpOwner.WeaponNitroConsumption = NitroConsumption;
  }
}

event bool AttemptFire(Controller C, bool bAltFire)
{
	local NitroVehicle ScorpOwner;
	
  if(Role != ROLE_Authority || bForceCenterAim)
		return false;

	if (FireCountdown <= 0)
	{
		//check nitro status
			
		if (Owner != None && Owner.IsA('NitroVehicle'))
  	{
    	ScorpOwner = NitroVehicle(Owner);
    	
    	if (ScorpOwner.NitroCharge < NitroConsumption)
    	{
    		if (ScorpOwner.Controller != None && ScorpOwner.Controller.IsA('PlayerController'))
					PlayerController(ScorpOwner.Controller).ReceiveLocalizedMessage(class'NitroVehiclesNoCampMessage', 0);
    		
    		FireCountdown = 1;
    		return false;
    	}
    	else
    		ScorpOwner.NitroCharge -= NitroConsumption;
    }
    else
    	return false; //some error
		
		CalcWeaponFire();
		
		if (bCorrectAim)
			WeaponFireRotation = AdjustAim(bAltFire);
			
		if (Spread > 0)
			WeaponFireRotation = rotator(vector(WeaponFireRotation) + VRand()*FRand()*Spread);

		DualFireOffset *= -1;

		Instigator.MakeNoise(1.0);
		if (bAltFire)
		{
			FireCountdown = AltFireInterval;
			AltFire(C);
		}
		else
		{
			FireCountdown = FireInterval;
			Fire(C);
		}
		AimLockReleaseTime = Level.TimeSeconds + FireCountdown * FireIntervalAimLock;

		return true;
	}

	return false;
}

simulated function OwnerEffects()
{
	local NitroVehicle ScorpOwner;
	
	//only do effects when nitro is good
	if (Owner != None && Owner.IsA('NitroVehicle'))
  {
  	ScorpOwner = NitroVehicle(Owner);
  	
  	if (ScorpOwner.NitroCharge < NitroConsumption )
  		return;
  }
  else
  	return;
	
  Super.OwnerEffects();
}

function Projectile SpawnProjectile(class<Projectile> ProjClass, bool bAltFire)
{
    local Projectile P;
    local ONSWeaponPawn WeaponPawn;
    local vector StartLocation, HitLocation, HitNormal, Extent;
    local float DamageMod, MomentumMod;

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
    	if (Owner != None)
    	{
	    	DamageMod = InterpCurveEval(DamageCurve, VSize(Owner.Velocity));
				MomentumMod = InterpCurveEval(MomentumCurve, VSize(Owner.Velocity));
	    }
	    else
	    {
	    	DamageMod = 0.4;
	    	MomentumMod = 0.05;
	    }
	    
			P.Damage *= DamageMod;
			P.MomentumTransfer *= MomentumMod;
	    	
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

defaultProperties
{
	DamageCurve=(Points=((InVal=0,OutVal=0.4),(InVal=550,OutVal=0.6),(InVal=800,OutVal=0.7),(InVal=1100,OutVal=0.85),(InVal=1500,OutVal=1.0),(InVal=2000,OutVal=1.0),(InVal=5000,OutVal=2.0)))
	MomentumCurve=(Points=((InVal=0,OutVal=0.05),(InVal=550,OutVal=0.3),(InVal=800,OutVal=0.6),(InVal=1100,OutVal=1.0),(InVal=1500,OutVal=1.0),(InVal=2000,OutVal=1.0),(InVal=5000,OutVal=2.0)))
	NitroConsumption=15
	ShakeRotMag=(X=0.00,Y=0.00,Z=80.00)
	ShakeRotRate=(X=0.00,Y=0.00,Z=2500.00)
	ShakeRotTime=4.00
	ShakeOffsetMag=(X=0.00,Y=0.00,Z=50.00)
	ShakeOffsetTime=6.00
}
