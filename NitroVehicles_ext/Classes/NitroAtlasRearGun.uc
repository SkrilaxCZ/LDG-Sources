class NitroAtlasRearGun extends ONSWeapon;

#exec OBJ LOAD FILE="..\Textures\ee_atlas_plus.utx"
#exec OBJ LOAD FILE="..\Sounds\ONSVehicleSounds-S.uax"

var bool bShowFlashEmitter, bOldShowFlashEmitter;

replication
{
	reliable if (Role == ROLE_Authority)
		bShowFlashEmitter;
}

simulated function int CheckPassengers()
{
	local int numPassengers, i;
	local ONSVehicle veh;
	
	numPassengers = 0;
	
	if (Owner == None || ONSWeaponPawn(Owner) == None || ONSWeaponPawn(Owner).VehicleBase == None)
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

simulated function PostNetReceive()
{
	if (bShowFlashEmitter && !bOldShowFlashEmitter)
	{
		if (FlashEmitter != None)
			FlashEmitter.Reset();
	}
	else if (!bShowFlashEmitter && bOldShowFlashEmitter)
	{
		if (FlashEmitter != None)
			FlashEmitter.Trigger(self, Instigator);
	}
	
	bOldShowFlashEmitter = bShowFlashEmitter;
}

simulated function InitEffects()
{
	Super.InitEffects();

	bOldShowFlashEmitter = bShowFlashEmitter;

	if (FlashEmitter != None && !bShowFlashEmitter)
		FlashEmitter.Trigger(self, Instigator);
}

simulated event FlashMuzzleFlash()
{
	if (Role == ROLE_Authority)
	{
		FlashCount++;
		NetUpdateTime = Level.TimeSeconds - 1;
	}
	else
		CalcWeaponFire();
		
	if ( (EffectEmitterClass != None) && EffectIsRelevant(Location,false) )
		EffectEmitter = spawn(EffectEmitterClass, self,, WeaponFireLocation, WeaponFireRotation);
}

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
			FireCountdown = FireInterval;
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
				FireCountdown = FireInterval;
			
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
	
	function Fire(Controller C)
	{
		if (!bShowFlashEmitter && FlashEmitter != None)
			FlashEmitter.Reset();
		
		bShowFlashEmitter = true;
		NetUpdateTime = Level.TimeSeconds - 1;
		
		SpawnProjectile(ProjectileClass, False);
	}
	
	function AltFire(Controller C)
	{
		if (!bShowFlashEmitter && FlashEmitter != None)
			FlashEmitter.Reset();
		
		bShowFlashEmitter = true;
		NetUpdateTime = Level.TimeSeconds - 1;
			
		if (AltFireProjectileClass == None)
			SpawnProjectile(ProjectileClass, True);
		else
			SpawnProjectile(AltFireProjectileClass, True);
	}
	
	function CeaseFire(Controller C)
	{
		if (bShowFlashEmitter)
		{
			bShowFlashEmitter = false;
			NetUpdateTime = Level.TimeSeconds - 1;
			
			if (FlashEmitter != None)
				FlashEmitter.Trigger(self, Instigator);
		}
	}
}

defaultproperties
{
	YawBone=REARgunBASE
	PitchBone=REARgunTURRET
	PitchUpLimit=13000
	PitchDownLimit=57500
	YawStartConstraint=0
	YawEndConstraint=65535
	WeaponFireAttachmentBone=Dummy02
	bAimable=True
	ProjectileClass=class'NitroAtlasPlasmaProjectile'
	GunnerAttachmentBone=REARgunBASE
	DualFireOffset=20
	RedSkin=Shader'ee_atlas_plus.AtlasGun'
	BlueSkin=Shader'ee_atlas_plus.AtlasGun'
	Mesh=SkeletalMesh'ONSWeapons-A.PRVrearGUN'
	DrawScale=0.80
	FireInterval=0.25
	FireForce="Laser01"
	FireSoundClass=sound'ONSVehicleSounds-S.Laser13'
	RotationsPerSecond=1.2
	AIInfo(0)=(bLeadTarget=true,RefireRate=0.95)
	RelativeLocation=(X=0,Y=-80,Z=-81)
	RelativeRotation=(Roll=0,Pitch=0,Yaw=16384)
	FlashEmitterClass=class'NitroAtlasRearGunFlash'
	bInstantRotation=true
	bDoOffsetTrace=true
	bNetNotify=true
}
