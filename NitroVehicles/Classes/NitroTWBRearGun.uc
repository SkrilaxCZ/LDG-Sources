//=============================================================================
// NitroTWBRearGun.
//=============================================================================
class NitroTWBRearGun extends NitroPRVRearGun;

function int CheckPassengers()
{
	local int numPassengers, i;
	local ONSVehicle veh;
	local bool bNoDriver;
	
	numPassengers = 0;
	bNoDriver = false;
	
	if (Owner == None || !Owner.IsA('ONSWeaponPawn') || ONSWeaponPawn(Owner).VehicleBase == None)
		return 0;
	
	veh = ONSWeaponPawn(Owner).VehicleBase;
	
	if (veh.Driver != None)
		numPassengers++;
	else
		bNoDriver = true;

	for (i = 0; i < veh.WeaponPawns.Length; i++)
	{
		if (veh.WeaponPawns[i] != None && veh.WeaponPawns[i].Driver != None)
			numPassengers++;
	}
	
	if (bNoDriver)
		numPassengers = Min(numPassengers, 1);
	
	return numPassengers;
}

function TraceFire(Vector Start, Rotator Dir)
{
	local Vector X, End, HitLocation, HitNormal, RefNormal;
	local Actor Other;
	local ONSWeaponPawn WeaponPawn;
	local Vehicle VehicleInstigator;
	local int Damage;
	local bool bDoReflect;
	local int ReflectNum;
	
	MaxRange();
	
	if ( bDoOffsetTrace )
	{
		WeaponPawn = ONSWeaponPawn(Owner);
		if ( WeaponPawn != None && WeaponPawn.VehicleBase != None )
		{
			if ( !WeaponPawn.VehicleBase.TraceThisActor(HitLocation, HitNormal, Start, Start + vector(Dir) * (WeaponPawn.VehicleBase.CollisionRadius * 1.5)))
				Start = HitLocation;
		}
		else if ( !Owner.TraceThisActor(HitLocation, HitNormal, Start, Start + vector(Dir) * (Owner.CollisionRadius * 1.5)))
			Start = HitLocation;
	}
	
	ReflectNum = 0;
	while ( true )
	{
		bDoReflect = false;
		X = Vector(Dir);
		End = Start + TraceRange * X;
		
		//skip past vehicle driver
		VehicleInstigator = Vehicle(Instigator);
		if ( ReflectNum == 0 && VehicleInstigator != None && VehicleInstigator.Driver != None )
		{
			VehicleInstigator.Driver.bBlockZeroExtentTraces = false;
			Other = Trace(HitLocation, HitNormal, End, Start, true);
			VehicleInstigator.Driver.bBlockZeroExtentTraces = true;
		}
		else
			Other = Trace(HitLocation, HitNormal, End, Start, True);
		
		if ( Other != None && (Other != Instigator || ReflectNum > 0) )
		{
			if (bReflective && Other.IsA('xPawn') && xPawn(Other).CheckReflect(HitLocation, RefNormal, DamageMin*0.25))
			{
			  bDoReflect = True;
			  HitNormal = vect(0,0,0);
			}
			else if (!Other.bWorldGeometry)
			{
			  Damage = (DamageMin + Rand(DamageMax - DamageMin));
				if ( Vehicle(Other) != None || Pawn(Other) == None )
				{
					HitCount++;
					LastHitLocation = HitLocation;
					SpawnHitEffects(Other, HitLocation, HitNormal);
				}
				
				if (CheckPassengers() == 1)
					Damage *= 0.5;
					
				Other.TakeDamage(Damage, Instigator, HitLocation, Momentum*X, DamageType);
				HitNormal = vect(0,0,0);
			}
			else
			{
			  HitCount++;
			  LastHitLocation = HitLocation;
			  SpawnHitEffects(Other, HitLocation, HitNormal);
			}
		}
		else
		{
			HitLocation = End;
			HitNormal = Vect(0,0,0);
			HitCount++;
			LastHitLocation = HitLocation;
		}
		
		SpawnBeamEffect(Start, Dir, HitLocation, HitNormal, ReflectNum);
		
		if ( bDoReflect && ++ReflectNum < 4 )
		{
			//Log("reflecting off"@Other@Start@HitLocation);
			Start	= HitLocation;
			Dir		= Rotator(RefNormal); //Rotator( X - 2.0*RefNormal*(X dot RefNormal) );
		}
		else
			break;
	}
	
	NetUpdateTime = Level.TimeSeconds - 1;
}

state InstantFireMode
{
	function CeaseFire(Controller C)
	{
		local int numPassengers;
		local float momentumScale;
		
		if (!bHoldingFire)
			return;

		ClientPlayForceFeedback(FireForce);
		AmbientSound = None;
		CalcWeaponFire();

		if (bCorrectAim)
			WeaponFireRotation = AdjustAim(false);
			
		numPassengers = CheckPassengers();
		
		switch (numPassengers)
		{
			case 1:
				momentumScale = 0.10;
				break;
			
			case 2:
				momentumScale = 0.66;
				break;
			
			case 3:
				momentumScale = 1;
				break;
		}
		
		DamageScale = FClamp((Level.TimeSeconds - StartHoldTime) / MaxHoldTime, MinDamageScale, 1.0);
		DamageMin = default.DamageMin * DamageScale;
		DamageMax = default.DamageMax * DamageScale;
		Momentum = default.Momentum * DamageScale * momentumScale;
		FireSoundPitch = 2.0 - DamageScale;

		Super(ONSWeapon).Fire(C);
		FireCountdown = FireInterval;
		bHoldingFire = false;
	}
}

defaultproperties
{
}
