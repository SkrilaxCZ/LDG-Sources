//=============================================================================
// NitroRVEnergyGun.
// Based on EONS Scorpion by Wail of Suicide
//=============================================================================

class NitroRVEnergyGun extends ONSWeapon;

#exec OBJ LOAD FILE=..\Sounds\ONSVehicleSounds-S.uax

var class<Projectile> TeamProjectileClasses[2];

state ProjectileFireMode
{
	function Fire(Controller C)
	{
		if (Vehicle(Owner) != None && Vehicle(Owner).Team < 2)
			ProjectileClass = TeamProjectileClasses[Vehicle(Owner).Team];
		else
			ProjectileClass = TeamProjectileClasses[0];
		
		Super.Fire(C);
	}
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
		if (bInheritVelocity)
		{
			P.Velocity += Instigator.Velocity;
			P.Speed += VSize(Instigator.Velocity);
			P.MaxSpeed += VSize(Instigator.Velocity);
		}
		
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

simulated function Tick(float deltaTime)
{
	local NitroVehicle ScorpOwner;
	
	Super.Tick(deltaTime);

	if (bActive && Owner != None && Owner.IsA('NitroVehicle'))
	{
  	ScorpOwner = NitroVehicle(Owner);
  	ScorpOwner.WeaponNitroConsumption = 0;
  }
}

defaultProperties
{
	Mesh=Mesh'ONSWeapons-A.RVnewGun'
	RedSkin=FinalBlend'NitroVehicles_rc.SCORPION.NewSkinGunRedFB'
	BlueSkin=FinalBlend'NitroVehicles_rc.SCORPION.NewSkinGunBlueFB'
	YawBone=rvGUNTurret
	YawStartConstraint=0
	YawEndConstraint=65535
	PitchBone=rvGUNbody
	PitchUpLimit=85000
	FireInterval=0.80
	FireSoundClass=sound'EnergyBallFire'
	TeamProjectileClasses[0]=class'NitroRVEnergyProjectile'
  TeamProjectileClasses[1]=class'NitroRVEnergyProjectileBlue'
	ProjectileClass=class'NitroRVEnergyProjectile'
	WeaponFireAttachmentBone=rvFirePoint
	bAimable=True
	AIInfo(0)=(bLeadTarget=true,WarnTargetPct=0.5,bFireOnRelease=true,RefireRate=0.80)
	bDoOffsetTrace=true
	bInheritVelocity=true
	CullDistance=7500.0
	AimTraceRange=6000
	bInstantRotation=True
	RotationsPerSecond=10.00
	RelativeLocation=(X=3.00,Y=-5.00,Z=0.00)
}
