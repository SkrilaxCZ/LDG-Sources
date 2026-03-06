class NitroRVWebLauncher extends ONSRVWebLauncher;

var float DamageModifier;

state ProjectileFireMode
{
	function CeaseFire(Controller C)
	{
		local vector GunDir, RightDir, FireDir;
		local int i, NumProjectiles;
		local float SpreadAngleRad, FireAngleRad; // Radians
		local ONSRVWebProjectileLeader Leader;
		local ONSRVWebProjectile P;

		if (!bHoldingFire)
			return;

		ClientPlayForceFeedback("BioRifleFire");

		AmbientSound = None;

		CalcWeaponFire();

		if (bCorrectAim)
			WeaponFireRotation = AdjustAim(false);

		// Defines plane in which projectiles will start travelling in.
		GunDir = vector(WeaponFireRotation);
		RightDir = normal( GunDir Cross vect(0,0,1) );

		NumProjectiles = MinProjectiles + (MaxProjectiles - MinProjectiles) * (FMin(Level.TimeSeconds - StartHoldTime, MaxHoldTime) / MaxHoldTime);
		bHoldingFire = false;

		SpreadAngleRad = SpreadAngle * (Pi/180.0);

		// Spawn all the projectiles
		for(i=0; i<NumProjectiles; i++)
		{
			FireAngleRad = (-0.5 * SpreadAngleRad * (NumProjectiles - 1)) + (i * SpreadAngleRad); // So shots are centered around FireAngle of zero.
			FireDir = (Cos(FireAngleRad) * GunDir) + (Sin(FireAngleRad) * RightDir);

			if(i == 0)
			{
				Leader = spawn(class'NitroRVWebProjectileLeader', self, , WeaponFireLocation, rotator(FireDir));

				if(Leader != None)
				{
					Leader.Velocity += InheritVelocityScale * Instigator.Velocity;

					Leader.Projectiles.Length = NumProjectiles;
					Leader.ProjTeam = C.GetTeamNum();

					Leader.Projectiles[0] = Leader;
					Leader.ProjNumber = 0;
					Leader.Leader = Leader;
					
					Leader.Velocity += Instigator.Velocity;
					Leader.Speed += VSize(Instigator.Velocity);
					Leader.MaxSpeed += VSize(Instigator.Velocity);
					Leader.Damage *= DamageModifier;
				}
			}
			else
			{
				P = spawn(class'NitroRVWebProjectile', self, , WeaponFireLocation, rotator(FireDir));

				if(P != None)
				{
					if(Leader != None)
					{
						Leader.Projectiles[i] = P;
						P.ProjNumber = i;
						P.Leader = Leader;
					}
				
					P.Velocity += Instigator.Velocity;
					P.Speed += VSize(Instigator.Velocity);
					P.MaxSpeed += VSize(Instigator.Velocity);
					P.Damage *= DamageModifier;
				}
			}
		}

		ShakeView();
		FlashMuzzleFlash();

		// Play firing noise
		if (bAmbientFireSound)
			AmbientSound = FireSoundClass;
		else
			PlayOwnedSound(FireSoundClass, SLOT_None, FireSoundVolume/255.0,, FireSoundRadius,, false);

		FireCountdown = FireInterval;
	}
}

defaultproperties
{
	RelativeLocation=(X=0.00,Y=-4.50,Z=0.00)
	DamageModifier=1.0
}