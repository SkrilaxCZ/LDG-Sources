class NitroAtlas extends NitroWheeledVehicle;

#exec OBJ LOAD FILE="..\Animations\ee_atlas_anm.ukx"
#exec OBJ LOAD FILE="..\Textures\ee_atlas_skn.utx"
#exec OBJ LOAD FILE="..\Textures\ee_atlas_gfx.utx"
#exec OBJ LOAD FILE="..\Sounds\ee_atlas_snd.uax"

var() material BlueSkin2;	// atlas skins have 2 textures
var() material RedSkin2;

var localized string SoloWarning, SoloPenalty;
var class<DamageType> ShieldImmunity;
var KRigidBodyState OldState;
var float BounceLimit;

simulated function PostBeginPlay()
{	
	Super.PostBeginPlay();
	
	//create joints
	JoinedWheels.Length = 2;
	JoinedWheels[0].A = Wheels[0];
	JoinedWheels[0].B = Wheels[1];
	JoinedWheels[1].A = Wheels[2];
	JoinedWheels[1].B = Wheels[3];
}

simulated event TeamChanged()
{
	local int i;

	if (Team == 0 && RedSkin != None && RedSkin2 != None)
	{
		// hack to stop the skins[0] slot from being lost
		Skins[0] = Shader'ee_atlas_skn.Atlas.atlas_wheel_spec';
		Skins[1] = RedSkin;
		Skins[2] = RedSkin2;
	}
	else if (Team == 1 && BlueSkin != None && BlueSkin2 != None)
	{
		// hack to stop the skins[0] slot from being lost
		Skins[0] = Shader'ee_atlas_skn.Atlas.atlas_wheel_spec';
		Skins[1] = BlueSkin;
		Skins[2] = BlueSkin2;
	}

	if (Level.NetMode != NM_DedicatedServer && Team <= 2 && SpawnOverlay[0] != None && SpawnOverlay[1] != None)
		SetOverlayMaterial(SpawnOverlay[Team], 1.5, True);

	for (i = 0; i < Weapons.Length; i++)
		Weapons[i].SetTeam(Team);

	if (Level.NetMode != NM_DedicatedServer)
	{
		for(i = 0; i < HeadlightCorona.Length; i++)
			HeadlightCorona[i].ChangeTeamTint(Team);
	}
}

function ChargeNitro(float DeltaTime, float RealVelocity)
{
	local float ChargeMultiplier;
	
	if (Level.NetMode != NM_Standalone && NumPassengers() < 2)
		ChargeMultiplier = 0.5;
	else
		ChargeMultiplier = 1.0;
	
	if (!bZapped && NitroCharge < 100 && RealVelocity >= NitroMinVelToCharge)
		NitroCharge += DeltaTime * NitroChargeRate * ChargeMultiplier;		
}

function ClientChargeNitro(float DeltaTime, float RealVelocity)
{
	local float ChargeMultiplier;
	
	if (Level.NetMode != NM_Standalone && NumPassengers() < 2)
		ChargeMultiplier = 0.5;
	else
		ChargeMultiplier = 1.0;
	
	if (!bZapped && NitroCharge < 100 && RealVelocity >= NitroMinVelToCharge)
		NitroCharge += DeltaTime * NitroChargeRate * ChargeMultiplier;	
}

simulated function DrawHUD(Canvas C)
{
	local PlayerController PC;
	local float XL, YL;
	local float IconSize, BarXLen, BarYLen, BarBorder;
	local Font KeyFont;
	local float KeyFontHeight;
	local int KeyFontType;
	
	Super.DrawHUD(C);
	
	// Don't draw if we are dead, scoreboard is visible, etc
	PC = PlayerController(Controller);
	if ( Health < 1 || PC == None || PC.myHUD == None || PC.MyHUD.bShowScoreboard || PC.myHUD.bShowLocalStats)
		return;
	
	if (Level.NetMode == NM_Standalone || NumPassengers() >= 2)
		return;
	
	//draw solo bender warning
	BarXLen = C.ClipX*0.15;
	BarYLen = BarXLen / 5;
	BarBorder = 3.0;
	
	IconSize = BarYLen - 2*BarBorder;
	
	//font
	GetSuitableFontForHeight(C, IconSize*0.5, KeyFont, KeyFontHeight, KeyFontType);
	
	C.Font = KeyFont;
	
	//background
	C.DrawColor = C.MakeColor(0,0,0,180);	
	C.SetPos(C.ClipX - (BarXLen + 2*BarBorder + IconSize), C.ClipY - BarYLen);
	C.DrawTile(Texture'HudContent.Generic.HUD', BarXLen + 2*BarBorder + IconSize, BarYLen, 251, 211, 0, 0);
	
	C.DrawColor = C.MakeColor(255,0,0,255);
	C.SetPos(C.ClipX - (BarXLen + IconSize + BarBorder), C.ClipY - (BarYLen - BarBorder));
	C.DrawTile(NitroIcon, IconSize, IconSize,0,0,64,64);
	C.StrLen(SoloWarning, XL, YL);
	C.SetPos(C.ClipX - (BarXLen-BarBorder), C.ClipY - (BarYLen - BarBorder) + IconSize*1/4 - YL/2);
	C.DrawText(SoloWarning);	
	C.SetPos(C.ClipX - (BarXLen-BarBorder), C.ClipY - (BarYLen - BarBorder) + IconSize*3/4 - YL/2);
	C.DrawText(SoloPenalty);	
}


function TakeDamage(int Damage, Pawn instigatedBy, Vector Hitlocation, Vector Momentum, class<DamageType> DamageType)
{
	if (bShielded && DamageType == ShieldImmunity)
	{
		//immune aganist that when shielded
		PlaySound(sound'WeaponSounds.ArmorHit', SLOT_Pain,2*TransientSoundVolume,,400);
	}
	else
		Super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
}

function Pawn CheckForHeadShot(Vector loc, Vector ray, float AdditionalScale)
{
	local vector X, Y, Z;
	
	GetAxes(Rotation,X,Y,Z);
	
	if (Driver != None && Driver.IsHeadShot(loc, ray, AdditionalScale))
		return Driver;
	
	return None;
}

function VehicleFire(bool bWasAltFire)
{
	if (bWasAltFire)
		ServerPlayHorn(1);
	else
		ServerPlayHorn(0);
}

simulated event bool KUpdateState(out KRigidBodyState newState)
{	
	local KRigidBodyState FixedState;
	local bool bOverriding, bAllTiresOverloaded;
	local vector LinVel, OldVel;
	local float XYLinVel, XYOldVel;
	local float VelSize;
	local int i;
	
	//check netcode
	if(Role != ROLE_Authority && bForceKarmaUpdateState)
	{
		newState = ChassisState;
		OldState = ChassisState;
		bForceKarmaUpdateState = false;
		return true;
	}
	
	//check velocity
	KGetRigidBodyState(FixedState);
	LinVel = KRBVecToVector(FixedState.LinVel);
	VelSize = VSize(LinVel);
	
	if (VelSize > CurrentVelocityLimit)
	{
		LinVel = LinVel / VelSize * CurrentVelocityLimit;
		FixedState.LinVel = KRBVecFromVector(LinVel);
		newState = FixedState;
		bOverriding = true;
	}
	
	//bounce filter
	bAllTiresOverloaded = true;
	
	for (i = 0; i < Wheels.Length; i++)	
	{	
		if (Wheels[i].TireLoad < WheelTireOverloadThreshold)
			bAllTiresOverloaded = false;
	}
	
	if (bAllTiresOverloaded)
	{
		XYLinVel = sqrt(LinVel.X*LinVel.X + LinVel.Y*LinVel.Y);
		OldVel = KRBVecToVector(OldState.LinVel);
		XYOldVel = sqrt(OldVel.X*OldVel.X + OldVel.Y*OldVel.Y);
		
		if (Abs(XYLinVel - XYOldVel) > BounceLimit)
		{
			LinVel = LinVel / VelSize * BounceLimit;
			FixedState.LinVel = KRBVecFromVector(LinVel);
			newState = FixedState;
			bOverriding = true;
		}
	}
	
	OldState = FixedState;
	return bOverriding;
}

// meshes only
simulated function UpdatePrecacheStaticMeshes()
{
	Super.UpdatePrecacheStaticMeshes();
	Level.AddPrecacheStaticMesh(StaticMesh'AW-2004Particles.Debris.Veh_Debris2');
	Level.AddPrecacheStaticMesh(StaticMesh'AW-2004Particles.Debris.Veh_Debris1');
	Level.AddPrecacheStaticMesh(StaticMesh'ee_atlas_msh.Atlas.atlas_collision_simple');
}

// materials only
simulated function UpdatePrecacheMaterials()
{
	Super.UpdatePrecacheMaterials();
	Level.AddPrecacheMaterial(Material'AW-2004Particles.Energy.SparkHead');
	Level.AddPrecacheMaterial(Material'ExplosionTex.Framed.exp2_frames');
	Level.AddPrecacheMaterial(Material'ExplosionTex.Framed.exp1_frames');
	Level.AddPrecacheMaterial(Material'ExplosionTex.Framed.we1_frames');
	Level.AddPrecacheMaterial(Material'AW-2004Particles.Fire.MuchSmoke1');
	Level.AddPrecacheMaterial(Material'AW-2004Particles.Fire.NapalmSpot');
	Level.AddPrecacheMaterial(Material'EpicParticles.Fire.SprayFire1');
	Level.AddPrecacheMaterial(Material'VehicleFX.Particles.DustyCloud2');
	Level.AddPrecacheMaterial(Material'VMParticleTextures.DirtKICKGROUP.dirtKICKTEX');
	Level.AddPrecacheMaterial(Material'Engine.GRADIENT_Fade');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.Atlas.atlas_light');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.Atlas.atlas_inner_spec');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.Atlas.atlas_outer_spec');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.Atlas.atlas_wheel_spec');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.AtlasTeamColor.atlas-red_inner_spec');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.AtlasTeamColor.atlas-blue_inner_spec');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.AtlasTeamColor.atlas-red_outer_spec');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.AtlasTeamColor.atlas-blue_outer_spec');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.AtlasWreck.atlas-wreck_inner');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.AtlasWreck.atlas-wreck_outer');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.AtlasWreck.atlas-wreck_wheel');
	Level.AddPrecacheMaterial(Material'ee_atlas_skn.Atlas.atlas_headlight');
}

defaultproperties
{
	RedSkin=Shader'ee_atlas_skn.AtlasTeamColor.atlas-red_inner_spec'
	RedSkin2=Shader'ee_atlas_skn.AtlasTeamColor.atlas-red_outer_spec'
	
	BlueSkin=Shader'ee_atlas_skn.AtlasTeamColor.atlas-blue_inner_spec'
	BlueSkin2=Shader'ee_atlas_skn.AtlasTeamColor.atlas-blue_outer_spec'
     
  BrakeLightOffset(0)=(X=-123.3,Y=75.15,Z=38.7)
  BrakeLightOffset(1)=(X=-123.3,Y=-75.15,Z=38.7)
  BrakeLightMaterial=Texture'EpicParticles.FlashFlare1'
	bMakeBrakeLights=true
     
	DrivingIdleSound=Sound'ee_atlas_snd.AtlasEngine'
	DrivingStartUpSound=Sound'ee_atlas_snd.AtlasStart'
	DrivingShutDownSound=Sound'ee_atlas_snd.AtlasExit'
	DrivingSoundVolume=255
	DrivingSoundRadius=400
	EngineRPMSoundRange=8000
	IdleRPM=500
	RevMeterScale=4000
	
	StartUpForce="RVStartUp"
	DestroyedVehicleMesh=StaticMesh'ee_atlas_msh.atlas-wreck'
	DestructionEffectClass=class'ONSSmallVehicleExplosionEffect'
	DisintegrationEffectClass=class'NitroAtlasDeath'
	DisintegrationHealth=-25
	DestructionLinearMomentum=(Min=200000,Max=300000)
	DestructionAngularMomentum=(Min=100,Max=150)
	DamagedEffectOffset=(X=112,Z=52)
	ImpactDamageMult=0.001
 
	HeadlightCoronaOffset(0)=(X=147.15,Y=13.50,Z=42.75)
	HeadlightCoronaOffset(1)=(X=147.15,Y=38.70,Z=42.75)
	HeadlightCoronaOffset(2)=(X=135.90,Y=63.00,Z=42.75)
	HeadlightCoronaOffset(3)=(X=147.15,Y=-13.50,Z=42.75)
	HeadlightCoronaOffset(4)=(X=147.15,Y=-38.70,Z=42.75)
	HeadlightCoronaOffset(5)=(X=135.90,Y=-63.00,Z=42.75)
	HeadlightCoronaMaterial=Texture'EpicParticles.FlashFlare1'
	HeadlightCoronaMaxSize=35.00
	HeadlightProjectorMaterial=Texture'ee_atlas_skn.atlas_headlight'
	HeadlightProjectorOffset=(X=-90.00,Y=0,Z=42.75)
	HeadlightProjectorRotation=(Roll=0,Pitch=-650,Yaw=0)
	HeadlightProjectorScale=0.50
     
	VehicleMass=3.5
	bDrawDriverInTP=true
	bDrawMeshInFP=true
	bHasHandbrake=true
	bSeparateTurretFocus=true
	DrivePos=(X=13,Y=-32,Z=85)
	ExitPositions(0)=(X=0,Y=-165,Z=100)
	ExitPositions(1)=(X=0,Y=165,Z=100)
	ExitPositions(2)=(X=0,Y=-165,Z=-100)
	ExitPositions(3)=(X=0,Y=165,Z=-100)
	EntryRadius=210
	FPCamPos=(X=13,Y=-32,Z=85)
	TPCamDistance=475
	CenterSpringForce="SpringONSSRV"
	TPCamLookat=(X=0,Y=0,Z=0)
	TPCamWorldOffset=(X=0,Y=0,Z=100)
	MomentumMult=1.20
	DriverDamageMult=0.25
  
  bAllowAirControl=True
	AirTurnTorque=35.0
	AirPitchTorque=35.0
	AirPitchDamping=35.0
	AirRollTorque=35.0
	AirRollDamping=35.0
  
	VehiclePositionString="in a NitroAtlas"
	VehicleNameString="NitroAtlas"
	RanOverDamageType=class'DamTypeNitroAtlasRoadkill'
	CrushedDamageType=class'DamTypeNitroAtlasPancake'
  
  MaxDesireability=0.40
	ObjectiveGetOutDist=1500.0
	bCanDoTrickJumps=true
	HornSounds(0)=Sound'ONSVehicleSounds-S.Horn06'
	HornSounds(1)=Sound'ONSVehicleSounds-S.Dixie_Horn'
	VehicleIcon=(Material=Texture'ee_atlas_gfx.atlas_icon',bIsGreyScale=True)
	GroundSpeed=940
	HealthMax=800
	Health=800
	bReplicateAnimations=True
	Mesh=SkeletalMesh'ee_atlas_anm.atlas_anim'
	DrawScale=0.9
	SoundVolume=180
	CollisionRadius=100
	CollisionHeight=40
  
	Begin Object class=NitroVehicleWheel Name=RRWheel
		bPoweredWheel=true
		bHandbrakeWheel=true
		BoneName="BackLeftTire"
		BoneRollAxis=AXIS_Y
		WheelRadius=26.6
		SupportBoneName="BackRightStrut"
		SupportBoneAxis=AXIS_X
	End Object
	Wheels(0)=NitroVehicleWheel'RRWheel'
	
	Begin Object class=NitroVehicleWheel Name=LRWheel
		bPoweredWheel=true
		bHandbrakeWheel=true
		BoneName="BackRightTire"
		BoneRollAxis=AXIS_Y
		WheelRadius=26.6
		SupportBoneName="BackLeftStrut"
		SupportBoneAxis=AXIS_X
	End Object
	Wheels(1)=NitroVehicleWheel'LRWheel'
	
	Begin Object class=NitroVehicleWheel Name=RFWheel
		bPoweredWheel=true
		SteerType=VST_Steered
		BoneName="FrontLeftTire"
		BoneRollAxis=AXIS_Y
		WheelRadius=26.6
		SupportBoneName="FrontRightStrut"
		SupportBoneAxis=AXIS_X
	End Object
	Wheels(2)=NitroVehicleWheel'RFWheel'
	
	Begin Object class=NitroVehicleWheel Name=LFWheel
		bPoweredWheel=true
		SteerType=VST_Steered
		BoneName="FrontRightTire"
		BoneRollAxis=AXIS_Y
		WheelRadius=26.6
		SupportBoneName="FrontLeftStrut"
		SupportBoneAxis=AXIS_X
	End Object
	Wheels(3)=NitroVehicleWheel'LFWheel'
  
	bAllowBigWheels=true

	WheelPenScaleCurve=(Points=((InVal=-10000,OutVal=2.25),(InVal=0,OutVal=2.25),(InVal=1250,OutVal=2.85),(InVal=10000,OutVal=2.85)))
	LandingWheelPenScale=1.0
	WheelScaleModifier=1.0
	WheelPenOffset=0.01
	WheelSoftness=0.025
	WheelRestitution=0.1
	WheelAdhesion=0.0
	WheelLongFrictionFunc=(Points=((InVal=0,OutVal=0.0),(InVal=100.0,OutVal=1.0),(InVal=200.0,OutVal=0.9),(InVal=10000000000.0,OutVal=0.9)))
	WheelLongFrictionScale=1.1
	WheelLatFrictionScale=1.5
	WheelLongSlip=0.001
	WheelLatFrictionFunc=(Points=((InVal=0.0,OutVal=1.0),(InVal=30.0,OutVal=1.0),(InVal=45.0,OutVal=0.9),(InVal=60.0,OutVal=0.7),(InVal=90.0,OutVal=0.5),(InVal=10000000000.0,OutVal=0.5)))
	WheelLatSlipFunc=(Points=((InVal=0.0,OutVal=0.0),(InVal=30.0,OutVal=0.009),(InVal=45.0,OutVal=0.00),(InVal=10000000000.0,OutVal=0.00)))

	WheelHandbrakeSlip=0.01
	WheelHandbrakeFriction=0.1
	WheelSuspensionTravel=7.0
	WheelSuspensionOffset=-7.0
	WheelSuspensionMaxRenderTravel=7.0
	WheelTireOverloadThreshold=168.0
	
	TurnDamping=35
	TurnDampingRestitution=(Points=((InVal=0.0,OutVal=1.0),(InVal=30.0,OutVal=1.2),(InVal=45.0,OutVal=1.4),(InVal=60.0,OutVal=1.75),(InVal=90.0,OutVal=2.0),(InVal=10000000000.0,OutVal=2.0)))

	HandbrakeThresh=200
	FTScale=0.03
	ChassisTorqueScale=0.7

	MinBrakeFriction=4.0
	MaxBrakeTorque=20.0
	MaxSteerAngleCurve=(Points=((InVal=0,OutVal=25.0),(InVal=1500.0,OutVal=11.0),(InVal=1000000000.0,OutVal=11.0)))
	SteerSpeed=110
	StopThreshold=100
	EngineBrakeFactor=0.0001
	EngineBrakeRPMScale=0.1
	EngineInertia=0.1
	WheelInertia=0.1

	TransRatio=0.15
	GearRatios[0]=-0.65
	GearRatios[1]=0.4
	GearRatios[2]=0.65
	GearRatios[3]=0.85
	GearRatios[4]=1.1
	ChangeUpPoint=2000
	ChangeDownPoint=1000
	LSDFactor=1.0

	FlipTorque=120
	FrictionCurve=(Points=((InVal=-1,OutVal=0.7,InVal=0,OutVal=0.7),(InVal=0.2,OutVal=0.8),(InVal=0.6,OutVal=1.0),(InVal=10000000000.0,OutVal=1.0)))
  
	NormalTorqueCurve=(Points=((InVal=0,OutVal=9.0),(InVal=200,OutVal=10.0),(InVal=1500,OutVal=11.0),(InVal=2800,OutVal=0.0),(InVal=4500,OutVal=0.0),(InVal=6000,OutVal=0.0)))
	NitroTorqueCurve=(Points=((InVal=0,OutVal=16.5),(InVal=200,OutVal=17.0),(InVal=1500,OutVal=18.5),(InVal=2800,OutVal=18.5),(InVal=4500,OutVal=12.0),(InVal=6000,OutVal=0.0)))
	
	BoostForceMagnitude=(Points=((InVal=0.0,OutVal=100.0),(InVal=10.0,OutVal=80.0),(InVal=20.0,OutVal=0.0)))
	
	NitroThrusterEffectOffset(0)=(X=-119.5,Y=-33.5,Z=29.0)
	NitroThrusterEffectOffset(1)=(X=-119.5,Y=33.5,Z=29.0)
	
	NitroThrusterEffectRotation(0)=(Pitch=0,Yaw=32768,Roll=0)
	NitroThrusterEffectRotation(1)=(Pitch=0,Yaw=32768,Roll=0)
	
	NitroTrailEffectOffset(0)=(X=-119.5,Y=-33.5,Z=29.0)
	NitroTrailEffectOffset(1)=(X=-119.5,Y=33.5,Z=29.0)

	NitroTrailEffectRotation(0)=(Pitch=0,Yaw=32768,Roll=0)
	NitroTrailEffectRotation(1)=(Pitch=0,Yaw=32768,Roll=0)	
	
	SteerBoneName="SteeringWheel"
	SteerBoneAxis=AXIS_Z
	SteerBoneMaxAngle=90

	bCanShield=true
	bCanRepair=true
	RepairsLeft=10
	ShieldsLeft=0
	RepairCost=60
	ShieldCost=25
  bToggleableShield=true
	ShieldDuration=10.0
  
	Begin Object class=KarmaParamsRBFull Name=KParams0
		KInertiaTensor(0)=1.0
		KInertiaTensor(3)=3.0
		KInertiaTensor(5)=3.0
		KCOMOffset=(X=-0.25,Z=-0.40)
		KLinearDamping=0.05
		KAngularDamping=0.05
		KStartEnabled=true
		bKNonSphericalInertia=true
		bHighDetailOnly=false
		bClientOnly=false
		bKDoubleTickRate=true
		bDestroyOnWorldPenetrate=true
		bDoSafetime=true
		KFriction=0.50
		KImpactThreshold=700.00
		KMaxSpeed=5000
	End Object
	KParams=KarmaParamsRBFull'KParams0'

	bDoStuntInfo=true
	DaredevilThreshInAirSpin=90.0
	DaredevilThreshInAirPitch=300.0
	DaredevilThreshInAirRoll=300.0
	DaredevilThreshInAirTime=3.6
	DaredevilThreshInAirDistance=51.0
	UserProfileName="NitroAtlas"
	UserProfileMenuName="Atlas"
		
	bAllowFastJump=true
	FastJumpInterval=1.0
	FastJumpForce=180000.0
	MinimunShieldPassengers=2
	
	PassengerWeapons(0)=(WeaponPawnClass=class'NitroAtlasRearGunPawn',WeaponBone="GunAttachment")
	
	SoloWarning="You are driving solo."
	SoloPenalty="-50% Nitro charging."
	
	ShieldImmunity=class'DamTypeNitroAtlasPlasma'
	BounceLimit=800
}