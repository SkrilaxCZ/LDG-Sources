class NitroLVRSideGun extends NitroTWBSideGun;

event bool AttemptFire(Controller C, bool bAltFire)
{
	local float CountDownMult;
	
  if(Role != ROLE_Authority || bForceCenterAim)
		return False;

	switch (CheckPassengers())
	{		
		case 2:
			CountDownMult = 0.75;
			break;
			
		case 3:
			CountDownMult = 0.5;
			break;
			
		default:
			CountDownMult = 1.0;
			break;
	}

	if (FireCountdown <= 0)
	{
		CalcWeaponFire();
		if (bCorrectAim)
			WeaponFireRotation = AdjustAim(bAltFire);
		if (Spread > 0)
			WeaponFireRotation = rotator(vector(WeaponFireRotation) + VRand()*FRand()*Spread);

		DualFireOffset *= -1;

		Instigator.MakeNoise(1.0);
		if (bAltFire)
		{
			FireCountdown = AltFireInterval * CountDownMult; 
			AltFire(C);
		}
		else
		{
			FireCountdown = FireInterval * CountDownMult; 
			Fire(C);
		}
		AimLockReleaseTime = Level.TimeSeconds + FireCountdown * FireIntervalAimLock;

	    return True;
	}

	return False;
}


simulated event OwnerEffects()
{
	local float CountDownMult;
	
	if (!bIsRepeatingFF)
	{
		if (bIsAltFire)
			ClientPlayForceFeedback( AltFireForce );
		else
			ClientPlayForceFeedback( FireForce );
	}
    ShakeView();

	switch (CheckPassengers())
	{		
		case 2:
			CountDownMult = 0.75;
			break;
			
		case 3:
			CountDownMult = 0.5;
			break;
			
		default:
			CountDownMult = 1.0;
			break;
	}

	if (Role < ROLE_Authority)
	{
		if (bIsAltFire)
			FireCountdown = AltFireInterval * CountDownMult;
		else
			FireCountdown = FireInterval * CountDownMult; //clientside calculation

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

defaultproperties
{
	RedSkin=FinalBlend'LVR.FBLVRRed'
	BlueSkin=FinalBlend'LVR.FBLVRBlue'
	FireInterval=0.400000
	AltFireInterval=0.400000
	DamageMin=35
	DamageMax=35
	ProjectileClass=Class'NitroLVRDynamicSkyMine'
}
