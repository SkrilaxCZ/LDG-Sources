class NitroAtlasStingerRearGun extends NitroAtlasRearGun;

#exec OBJ LOAD FILE="..\Sounds\ee_atlas_snd.uax"

var float AlternateFireInterval;
var bool bSwappedFireInterval;

event bool AttemptFire(Controller C, bool bAltFire)
{
  if(Role != ROLE_Authority || bForceCenterAim)
		return false;

	if (FireCountdown <= 0)
	{
		//check passengers
		if (CheckPassengers() < 2)
		{
  		if (ONSWeaponPawn(Owner) != None && PlayerController(ONSWeaponPawn(Owner).Controller) != None)
				PlayerController(ONSWeaponPawn(Owner).Controller).ReceiveLocalizedMessage(class'GunOfflineMessage', 0);
  		
  		if (bShowFlashEmitter)
			{
				bShowFlashEmitter = false;
				NetUpdateTime = Level.TimeSeconds - 1;
				
				if (FlashEmitter != None)
					FlashEmitter.Trigger(self, Instigator);
			}
  		
  		FireCountdown = 1;
  		return false;
    }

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
			if (bSwappedFireInterval)
			{
				bSwappedFireInterval = false;
				FireCountdown = FireInterval;
			}
			else
			{
				bSwappedFireInterval = true;
				FireCountdown = AlternateFireInterval;
			}
			
			Fire(C);
		}
		
		AimLockReleaseTime = Level.TimeSeconds + FireCountdown * FireIntervalAimLock;
		return true;
	}

	return false;
}

state ProjectileFireMode
{	
	simulated function OwnerEffects()
	{
		if (CheckPassengers() < 2)
			return;
		
		if (Role < ROLE_Authority)
		{			
			if (FlashEmitter != None)
				FlashEmitter.Reset();
				
			if (bIsAltFire)
				FireCountdown = AltFireInterval;
			else
			{
				if (bSwappedFireInterval)
				{
					bSwappedFireInterval = false;
					FireCountdown = FireInterval;
				}
				else
				{
					bSwappedFireInterval = true;
					FireCountdown = AlternateFireInterval;
				}
			}
			
			AimLockReleaseTime = Level.TimeSeconds + FireCountdown * FireIntervalAimLock;
			
			FlashMuzzleFlash();
			
			if (AmbientEffectEmitter != None)
				AmbientEffectEmitter.SetEmitterStatus(true);
			
			// Play firing noise
			if (!bAmbientFireSound)
			{
				if (bIsAltFire)
					PlaySound(AltFireSoundClass, SLOT_None, FireSoundVolume/255.0,, AltFireSoundRadius,, false);
				else
					PlaySound(FireSoundClass, SLOT_None, FireSoundVolume/255.0,, FireSoundRadius,, false);
			}
		}
	}
}

simulated function SetFireRateModifier(float Modifier)
{
	if (FireInterval == AltFireInterval)
	{
		FireInterval = default.FireInterval / Modifier;
		AlternateFireInterval = default.AlternateFireInterval / Modifier;
		AltFireInterval = FireInterval;
	}
	else
	{
		FireInterval = default.FireInterval / Modifier;
		AlternateFireInterval = default.AlternateFireInterval / Modifier;
		AltFireInterval = default.AltFireInterval / Modifier;
	}
}

defaultproperties
{
	FireInterval=1.10
	AlternateFireInterval=0.20
	FireSoundClass=sound'ee_atlas_snd.StingerFire'
	ProjectileClass=class'NitroAtlasStingerProjectile'
	FlashEmitterClass=class'NitroAtlasStingerRearGunFlash'
}