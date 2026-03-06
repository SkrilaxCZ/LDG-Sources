class NitroHybridBender extends NitroTWB;

var float NextMorphTime;
var bool bPressCheck;

static function StaticPrecache(LevelInfo L)
{
	L.AddPrecacheMaterial(Material'NitroVehicles_rc.HYBRID.HybridBenderRedFB');
  L.AddPrecacheMaterial(Material'NitroVehicles_rc.HYBRID.HybridBenderBlueFB');
	
	Super.StaticPrecache(L);
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Material'NitroVehicles_rc.HYBRID.HybridBenderRedFB');
  Level.AddPrecacheMaterial(Material'NitroVehicles_rc.HYBRID.HybridBenderBlueFB');
	
	Super.UpdatePrecacheMaterials();
}

simulated function DrivingStatusChanged()
{
	Super.DrivingStatusChanged();	
	
	if (bDriving)
	{
		if (VehicleMode == VM_Driving)
			NextMorphTime = Level.TimeSeconds + 0.5;
		else
			NextMorphTime = Level.TimeSeconds + 0.2;
	}
}

//no nitro for this one - morph
function ServerNitroOn()
{
	if (Level.Game.bGameEnded)
		return;
	
	if(NextMorphTime < Level.TimeSeconds && !bNoModeSwitch)
	{
		if (NitroCharge > NitroActivationThreshold && VehicleMode == VM_Driving)
			SwitchToMode(VM_Flying, true);
		else if (VehicleMode == VM_Flying)
			SwitchToMode(VM_Driving, true);
	}
}

function ServerNitroOff();

simulated exec function NitroOn()
{
	if (bPressCheck)
		return;
	
	Super.NitroOn();
	bPressCheck = true;
}

simulated exec function NitroOff()
{
	bPressCheck = false;
}

simulated function TickFly (float DeltaTime)
{	
	Super.TickFly(DeltaTime);
		
	if (Role == ROLE_Authority && !Level.Game.bGameEnded)
	{
		NitroCharge -= DeltaTime * NitroDischargeRate;
		
		if (NitroCharge <= 0 && !bNoModeSwitch)
			SwitchToMode(VM_Driving, true);
	}
}

defaultproperties
{
	VehiclePositionString="in a Teamwork HybridBender"
	VehicleNameString="Teamwork HybridBender"
	PlateFallbackName="HYBRID"
	
	RanOverDamageType=class'DamTypeNitroHBRoadkill'
	CrushedDamageType=class'DamTypeNitroHBPancake'
	
	VehicleNotes[1]="This vehicle switches between driving / flying mode."
	VehicleNotes[2]="Driving in driving mode charges flying engine."
	
	RedSkin=FinalBlend'NitroVehicles_rc.HYBRID.HybridBenderRedFB'
	BlueSkin=FinalBlend'NitroVehicles_rc.HYBRID.HybridBenderBlueFB'
	
	PassengerWeapons(0)=(WeaponPawnClass=Class'NitroHBSideGunPawn',WeaponBone="Dummy01")
	PassengerWeapons(1)=(WeaponPawnClass=Class'NitroHBRearGunPawn',WeaponBone="Dummy02")
	
	NitroChargeRate=4
	NitroActivationThreshold=10
	NitroMinVelToCharge=600
	NitroDischargeRate=15
	
	RepairCost=20
	
	Health=800
	HealthMax=800
	
	ChangeUpPoint=2500
	EngineRPMSoundRange=11000
	
	bCanShield=False
	bCanRepair=True
	RepairsLeft=5
	ShieldsLeft=0
	
	MaxPitchSpeed=1500
	
	NormalTorqueCurve=(Points=((InVal=0,OutVal=7.5),(InVal=200,OutVal=11.0),(InVal=1500,OutVal=16.5),(InVal=3500,OutVal=5.0),(InVal=4500,OutVal=2.1),(InVal=6000,OutVal=0.0)))
	NitroTorqueCurve=(Points=((InVal=0,OutVal=7.5),(InVal=200,OutVal=11.0),(InVal=1500,OutVal=16.5),(InVal=3500,OutVal=5.0),(InVal=4500,OutVal=2.1),(InVal=6000,OutVal=0.0)))
	
	FrictionCurve=(Points=((InVal=-1,OutVal=0.3,InVal=0,OutVal=0.3),(InVal=0.2,OutVal=0.6),(InVal=0.6,OutVal=0.8),(InVal=10000000000.0,OutVal=0.8)))
	
	FlyThrusterEffectOffset(0)=(X=-142.5,Y=-30,Z=-16.6)
	FlyThrusterEffectOffset(1)=(X=-142.5,Y=30,Z=-16.6)
	FlyThrusterEffectOffset(2)=(X=93,Y=-19,Z=-45)
	FlyThrusterEffectOffset(3)=(X=93,Y=19,Z=-45)
	FlyThrusterEffectOffset(4)=(X=-116.5,Y=-19,Z=-45)
	FlyThrusterEffectOffset(5)=(X=-116.5,Y=19,Z=-45)
	
	FlyThrusterEffectDynamicThrust(0)=0
	FlyThrusterEffectDynamicThrust(1)=0
	FlyThrusterEffectDynamicThrust(2)=0
	FlyThrusterEffectDynamicThrust(3)=0
	FlyThrusterEffectDynamicThrust(4)=0
	FlyThrusterEffectDynamicThrust(5)=0
	
	FlyThrusterEffectRotation(0)=(Pitch=0,Yaw=32768,Roll=0)
	FlyThrusterEffectRotation(1)=(Pitch=0,Yaw=32768,Roll=0)
	FlyThrusterEffectRotation(2)=(Pitch=-16384,Yaw=0,Roll=0)
	FlyThrusterEffectRotation(3)=(Pitch=-16384,Yaw=0,Roll=0)
	FlyThrusterEffectRotation(4)=(Pitch=-16384,Yaw=0,Roll=0)
	FlyThrusterEffectRotation(5)=(Pitch=-16384,Yaw=0,Roll=0)
	
	FlyStreamerEffectOffset(0)=(X=-172.5,Y=-30,Z=-16.6)
	FlyStreamerEffectOffset(1)=(X=-172.5,Y=30,Z=-16.6)
	
	FlyStreamerEffectRotation(0)=(Pitch=0,Yaw=32768,Roll=0)
	FlyStreamerEffectRotation(1)=(Pitch=0,Yaw=32768,Roll=0)

	FlyStreamerOpacityRamp=(Min=1200.000000,Max=1600.000000)
	FlyStreamerOpacityChangeRate=1.0
	FlyStreamerOpacityMax=0.7

	FlyThrusterEffectClass=class'NitroRaptorThruster'

	UprightStiffness=500
	UprightDamping=300

	MaxThrustForce=100.0
	MaxNitroThrustForce=100.0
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
	bCanCarryFlag=false

	FlyingIdleSound=sound'ONSVehicleSounds-S.AttackCraft.AttackCraftIdle'
	FlyingStartUpSound=sound'ONSVehicleSounds-S.AttackCraft.AttackCraftStartUp'
	FlyingShutDownSound=sound'ONSVehicleSounds-S.AttackCraft.AttackCraftShutDown'
	FlyingSoundVolume=160
	FlyingSoundRadius=200

	FlyingVelocityLimit=2500
	NitroFlyingVelocityLimit=2500
	
	bAllowChargingJump=False
	bAllowAirControl=True
	
	NitroIcon=Texture'nv_plane'
	
	WheelLatFrictionScale=1.2
	UserProfileName="NitroHB"
	UserProfileMenuName="HybridBender"
}