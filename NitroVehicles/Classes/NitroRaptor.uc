class NitroRaptor extends NitroChopperVehicle;

event TakeImpactDamage(float AccelMag)
{
	local int Damage;

	Damage = int(AccelMag * ImpactDamageModifier());
	
	if (Vehicle(ImpactInfo.Other) != None && (Vehicle(ImpactInfo.Other).Team != Team) && !Vehicle(ImpactInfo.Other).bCanFly)
		Damage = Health;
	
	TakeDamage(Damage, Self, ImpactInfo.Pos, vect(0,0,0), class'DamTypeONSVehicle');
	//FIXME - Scale sound volume to damage amount
	if (ImpactDamageSounds.Length > 0)
		PlaySound(ImpactDamageSounds[Rand(ImpactDamageSounds.Length-1)],,TransientSoundVolume * 2.5 * (Clamp(Damage, 75, 300) / 300));

    if (Health < 0 && (Level.TimeSeconds - LastImpactExplosionTime) > TimeBetweenImpactExplosions)
    {
        VehicleExplosion(Normal(ImpactInfo.ImpactNorm), 0.5);
        LastImpactExplosionTime = Level.TimeSeconds;
    }

	if ( (Controller != None) && (KarmaBoostDest(Controller.MoveTarget) != None) && Controller.InLatentExecution(Controller.LATENT_MOVETOWARD) )
		Controller.MoveTimer = -1;
}

defaultproperties
{
	VehicleMode=VM_Flying
	
	Mesh=Mesh'ONSVehicles-A.AttackCraft'
	
	RedSkin=Shader'VMVehicles-TX.AttackCraftGroup.AttackCraftChassisFinalRED'
	BlueSkin=Shader'VMVehicles-TX.AttackCraftGroup.AttackCraftChassisFinalBLUE'
	
	DriverWeapons(0)=(WeaponClass=class'Onslaught.ONSAttackCraftGun',WeaponBone=PlasmaGunAttachment);
	
	DestroyedVehicleMesh=StaticMesh'ONSDeadVehicles-SM.AttackCraftDead'
	DestructionEffectClass=class'Onslaught.ONSVehicleExplosionEffect'
	DisintegrationEffectClass=class'Onslaught.ONSVehDeathAttackCraft'
	DestructionLinearMomentum=(Min=50000,Max=150000)
	DestructionAngularMomentum=(Min=100,Max=300)
	
	FlyingVelocityLimit=2500
	NitroFlyingVelocityLimit=5000
	
	DesiredVelocityLimit=2500
	CurrentVelocityLimit=2500
	
	bCanShield=False
	bCanRepair=False
	RepairsLeft=0
	ShieldsLeft=0	
	
	Health=300
	HealthMax=300
	DriverDamageMult=0.0
	CollisionHeight=+70.0
	CollisionRadius=150.0
	ImpactDamageMult=0.0010
	RanOverDamageType=class'DamTypeNitroRaptorRoadkill'
	CrushedDamageType=class'DamTypeNitroRaptorPancake'
	
	FlyingIdleSound=sound'ONSVehicleSounds-S.AttackCraft.AttackCraftIdle'
	FlyingStartUpSound=sound'ONSVehicleSounds-S.AttackCraft.AttackCraftStartUp'
	FlyingShutDownSound=sound'ONSVehicleSounds-S.AttackCraft.AttackCraftShutDown'
	MaxPitchSpeed=2000
	FlyingSoundVolume=160
	FlyingSoundRadius=200
	
	StartUpForce="AttackCraftStartUp"
	ShutDownForce="AttackCraftShutDown"
	
	FlyThrusterEffectOffset(0)=(X=-148,Y=-26,Z=51);
	FlyThrusterEffectOffset(1)=(X=-148,Y=26,Z=51);
	
	FlyThrusterEffectRotation(0)=(Pitch=0,Yaw=32768,Roll=0)
	FlyThrusterEffectRotation(1)=(Pitch=0,Yaw=32768,Roll=0)
	
	FlyThrusterEffectDynamicThrust(0)=1
	FlyThrusterEffectDynamicThrust(1)=1
	
	FlyStreamerEffectOffset(0)=(X=-219,Y=-35,Z=57);
	FlyStreamerEffectOffset(1)=(X=-219,Y=35,Z=57);
	FlyStreamerEffectOffset(2)=(X=-52,Y=-24,Z=142);
	FlyStreamerEffectOffset(3)=(X=-52,Y=24,Z=142);
	
	FlyStreamerEffectRotation(0)=(Pitch=0,Yaw=32768,Roll=0)
	FlyStreamerEffectRotation(1)=(Pitch=0,Yaw=32768,Roll=0)
	FlyStreamerEffectRotation(2)=(Pitch=0,Yaw=32768,Roll=0)
	FlyStreamerEffectRotation(3)=(Pitch=0,Yaw=32768,Roll=0)	
	
	FlyStreamerOpacityRamp=(Min=1200.000000,Max=1600.000000)
	FlyStreamerOpacityChangeRate=1.0
	FlyStreamerOpacityMax=0.7
	
	bShowDamageOverlay=True
	
	TPCamDistance=500
	TPCamLookAt=(X=0.0,Y=0.0,Z=0)
	TPCamWorldOffset=(X=0,Y=0,Z=200)
	
	bDrawDriverInTP=False
	bDrawMeshInFP=False
	bTurnInPlace=true
	bCanStrafe=true
	
	UprightStiffness=500
	UprightDamping=300
	
	MaxThrustForce=100.0
	MaxNitroThrustForce=300.0
	LongDamping=0.05
	
	MaxStrafeForce=80.0
	LatDamping=0.05
	
	MaxRiseForce=50.0
	UpDamping=0.05
	
	TurnTorquePFactor=600.0
	TurnTorqueDFactor=5000.0
	TurnTorqueMax=200.0
	TurnDamping=50.0
	MaxYawRate=1.5
	
	PitchTorqueFactor=200.0
	PitchTorqueMax=35.0
	PitchDamping=20.0
	
	RollTorqueTurnFactor=450.0
	RollTorqueStrafeFactor=50.0
	RollTorqueMax=50.0
	RollDamping=30.0
	
	MaxRandForce=3.0
	RandForceInterval=0.75
	
	StopThreshold=100
	VehicleMass=4.0
	
	EntryPosition=(X=-40,Y=0,Z=0)
	EntryRadius=210.0
	
	ExitPositions(0)=(X=0,Y=-165,Z=100)
	ExitPositions(1)=(X=0,Y=165,Z=100)
	
	HeadlightCoronaOffset(0)=(X=76,Y=14,Z=-24)
	HeadlightCoronaOffset(1)=(X=76,Y=-14,Z=-24)
	HeadlightCoronaMaterial=Material'EpicParticles.flashflare1'
	HeadlightCoronaMaxSize=60
	
	DamagedEffectOffset=(X=-120,Y=10,Z=65)
	DamagedEffectScale=1.0
	
	Begin Object Class=KarmaParamsRBFull Name=KParams0
		KStartEnabled=True
		KFriction=0.5
		KLinearDamping=0.05
		KAngularDamping=0.05
		KImpactThreshold=600
		bKNonSphericalInertia=True
		bHighDetailOnly=False
		bClientOnly=False
		bKDoubleTickRate=True
		KInertiaTensor(0)=1.0
		KInertiaTensor(1)=0.0
		KInertiaTensor(2)=0.0
		KInertiaTensor(3)=3.0
		KInertiaTensor(4)=0.0
		KInertiaTensor(5)=3.5
		KCOMOffset=(X=-0.25,Y=0.0,Z=0.0)
		bDestroyOnWorldPenetrate=True
		bDoSafetime=True
		KMaxSpeed=5000
		Name="KParams0"
	End Object
	KParams=KarmaParams'KParams0'
	
	VehiclePositionString="in a Raptor"
	VehicleNameString="Raptor"
	GroundSpeed=2000
	bDriverHoldsFlag=false
	FlagOffset=(Z=80.0)
	FlagBone=PlasmaGunAttachment
	FlagRotation=(Yaw=32768)
	bCanCarryFlag=false
	
	HornSounds(0)=sound'ONSVehicleSounds-S.Horn03'
	HornSounds(1)=sound'ONSVehicleSounds-S.Horn07'
	MaxDesireability=0.6
	
	NitroChargeRate=18
	NitroDischargeRate=60
	NitroActivationThreshold=50
	RepairCost=70
	ShieldCost=70
	
	FlyThrusterEffectClass=class'NitroRaptorThruster'
}