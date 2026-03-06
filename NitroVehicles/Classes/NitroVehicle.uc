//-----------------------------------------------------------
// This is the base class for nitro vehicles
//-----------------------------------------------------------
class NitroVehicle extends ONSVehicle
	dependson(NVDifferential)
	abstract;

#exec OBJ LOAD FILE=..\Textures\InterfaceContent.utx
#exec OBJ LOAD FILE=..\Textures\HudContent.utx
#exec OBJ LOAD FILE=..\Sounds\ONSVehicleSounds-S.uax
#exec OBJ LOAD FILE=..\Sounds\PickupSounds.uax
#exec OBJ LOAD FILE=..\Sounds\ONSVehicleSounds-S.uax

//Nitro declarations
//==============================================================================

//nitro
var bool bNitro;											//whether this vehicle has active nitro
var bool bShielded;										//whether shielded
var bool bRcvrShielded;								//whether recovery shielded (can't fire)
var bool bZapped;											//whether zapped

var float NitroCharge; 								//the nitro charge level
var float NitroActivationThreshold;		//min nitro to start
var float RepairCooldownTime;					//repair cooldown time (note: this is also a client-side variable)
var float ShieldExpirationTime;				//shield expiration time (note: this is also a client-side variable)
var float ZapExpirationTime;					//EMP expiration time (note: this is also a client-side variable)

var(NitroVehicle) byte RepairsLeft, ShieldsLeft;	//how much repair and shields is left

//horn interval
var float HornInterval;

//Global NV client for this vehicle
var NitroVehiclesClient NVClient;

//Client state variables
var bool bWasNitro;
var bool bWasShielded;
var bool bWasZapped;

//Properties
var float RepairCost, ShieldCost; //how much repair and shield cost
var int RepairAmount;
var float ZapDuration;
var float ShieldDuration;
var float RcvrShieldDuration;
var int MinimunShieldPassengers;

const NVSTATE_FLAG_NITRO = 0x01;
const NVSTATE_FLAG_SHIELDED = 0x02;
const NVSTATE_FLAG_RCVR_SHIELDED = 0x04;
const NVSTATE_FLAG_ZAPPED = 0x08;

//persistent variables
var const bool bCanRepair, bCanShield;	//whether the vehicle can repair or shield

var float NitroDischargeRate;			//how fast the Nitro discharges
var float NitroChargeRate;				//how fast the Nitro charge
var float NitroMinVelToCharge;		//minimal velocity in order to charge nitro (default -5000 => anytime)
var float WeaponNitroConsumption;	//how much nitro weapon eats
var float RealThrottle;						//real throttle

var InterpCurve		BoostForceMagnitude;
var InterpCurve		SlopeForceModifier;

var float MessageDeliveryTime;

//Toggleable shield
//ShieldCost is minimal nitro charge for shield activation
//ShieldDuration is then duration of the shield for 100 charge 
var bool bToggleableShield; //whether the shield is toggleable
var float ShieldCharge;
var float ShieldChargeRate;
var float ShieldMinVelToCharge;
var float NextShieldActivation;

//enter message
var localized string ChangeNitroString;
var() array<Interactions.EInputKey> AssistKeys;
var bool bNitroKeyEnabled, bRepairKeyEnabled, bShieldKeyEnabled, bMeepMeepKeyEnabled;

var array<byte> DisplayAssistKeys;
var() localized array<String> VehicleNotes;

//nitro effects
var()   array<vector>					NitroThrusterEffectOffset;
var()   array<rotator>				NitroThrusterEffectRotation;
var     array<NitroThruster>	NitroThrusterEffect;

var()		array<vector>					NitroTrailEffectOffset;
var()		array<rotator>				NitroTrailEffectRotation;
var			array<NitroTrail>			NitroTrailEffect;

var()		float									NitroTrailOpacity;
var 		float									OldNitroTrailOpacity;

var			NitroSound						SoundEffect;	
var			array<NitroSkid>			SkidEffect;		

// Whether ghost other drivers (make their vehicles appear transparent)
// This is used in trials and needs to be overriden in subclass
var bool bGhostOtherDrivers;

var() Material GhostRedSkin;
var() Material GhostBlueSkin;
var() array<Material> GhostSkins;

//Driving declarations
//==============================================================================

// wheel params
var() float					WheelScaleModifier;
var()	float					WheelSoftness;
var()	float					WheelPenOffset;
var()	float					WheelRestitution;
var()	float					WheelAdhesion;
var()	float					WheelInertia;
var()	InterpCurve		WheelLongFrictionFunc;
var()	float					WheelLongSlip;
var()	InterpCurve		WheelLatSlipFunc;
var()	float					WheelLongFrictionScale;
var()	InterpCurve		WheelLatFrictionFunc;
var()	float					WheelLatFrictionScale;
var()	float					WheelHandbrakeSlip;
var()	float					WheelHandbrakeFriction;
var()	float					WheelSuspensionTravel;
var()	float					WheelSuspensionOffset;
var()	float					WheelSuspensionMaxRenderTravel;
var() float					WheelTireOverloadThreshold;
var() InterpCurve		WheelPenScaleCurve;
var() float         LandingWheelPenScale;

var array<NVDifferential.JoinedWheels> JoinedWheels; //for differential

var()	float					FTScale;
var()	float					ChassisTorqueScale;
var()	float					MinBrakeFriction;

var()	InterpCurve		MaxSteerAngleCurve; // degrees based on velocity
var()	InterpCurve		TorqueCurve; // Engine output torque
var() InterpCurve		NormalTorqueCurve;
var() InterpCurve		NitroTorqueCurve;

var()	float					GearRatios[5]; // 0 is reverse, 1-4 are forward
var()	int						NumForwardGears;
var()	float					TransRatio; // Other (constant) gearing
var()	float					ChangeUpPoint;
var()	float					ChangeDownPoint;
var()	float					LSDFactor;

var()	float					EngineBrakeFactor;
var()	float					EngineBrakeRPMScale;

var()	float					MaxBrakeTorque;
var()	float					SteerSpeed; // degrees per second
var()	float					HandbrakeThresh;

var()	float					EngineInertia; // Pre-gear box engine inertia (racing flywheel etc.)

var()	float					IdleRPM;
var()	float					EngineRPMSoundRange;

var()	name					SteerBoneName;
var()	EAxis					SteerBoneAxis;
var()	float					SteerBoneMaxAngle; // degrees

// Wheel dirt emitter
var     array<ONSDirtSlipEffect>    Dust; // FL, FR, RL, RR
var()   float                       DustSlipRate; // Ratio between dust kicked up and amount wheels are slipping
var()   float                       DustSlipThresh;

// Internal
var		float			OutputBrake;
var		float			OutputGas;
var		float			OutputSteering;
var		bool			OutputHandbrake;
var		int				Gear;

var		float			ForwardVel;
var		bool			bIsInverted;
var		bool			bIsDriving;
var		float			NumPoweredWheels;

var		float			TotalSpinVel;
var		float			EngineRPM;
var		float			ActualSteering;

// Rev meter
var		material	RevMeterMaterial;
var()	float			RevMeterPosX;
var()	float			RevMeterPosY;
var()	float			RevMeterScale;
var()	float			RevMeterSizeY;

// Brake lights
var()	bool								bMakeBrakeLights;
var()	vector							BrakeLightOffset[2];
var		ONSBrakelightCorona	BrakeLight[2];
var()	Material						BrakeLightMaterial;

var()	bool				bAllowAirControl;
var()	bool				bAllowChargingJump;
var		bool				bAllowBigWheels;

// Jumping
var	bool				  bPushDown; //jump is being charged

var()	float				MaxJumpForce;
var   float       JumpForce;

var()	float				MaxJumpSpin;
var	  float       JumpSpin;

var()	float				JumpChargeTime;
var   float				DesiredJumpForce; //used by AI
var   string			JumpFeedbackForce;

var		sound				JumpSound;

var()	float				JumpMeterOriginX, JumpMeterOriginY;
var()	float				JumpMeterWidth, JumpMeterHeight, JumpMeterSpacing;
var()	color				JumpMeterColor, SpinMeterColor;
var   Texture			JumpMeterTexture;

var 	InterpCurve	FrictionCurve;
var 	float				FrictionCoefficient;

// Air control
var		float				OutputPitch;
var()	float				AirTurnTorque;
var()	float				AirPitchTorque;
var()	float				AirPitchDamping; // This is on even if bAllowAirControl is false.
var()	float				AirRollTorque;
var()	float				AirRollDamping;
var()	float				MinAirControlDamping; // To limit max speed you can spin/flip at.

var   float				FenderBenderSpeed;
var		float				LastFenderBenderTime;

struct VehicleStateDrv
{	
	var byte				ServerHandbrake;
	var byte				ServerBrake;
	var byte				ServerGas;
	var byte				ServerGear;
	var	byte				ServerSteering;
	
	var byte				NitroCharge;
	var byte				Flags;
};

var VehicleStateDrv MyVehicleStateDrv, OldVehicleStateDrv;

//Flying declarations
//==============================================================================

var()	float				UprightStiffness;
var()	float				UprightDamping;

var()	float				MaxNitroThrustForce;
var()	float				MaxThrustForce;
var()	float				LongDamping;

var()	float				MaxStrafeForce;
var()	float				LatDamping;

var()	float				MaxRiseForce;
var()	float				UpDamping;

var()	float				TurnTorquePFactor;
var()	float				TurnTorqueDFactor;
var()	float				TurnTorqueMax;
var() InterpCurve	TurnDampingRestitution;
var()	float				TurnDamping; 
var()	float				MaxYawRate;

var()	float				PitchTorqueFactor;
var()	float				PitchTorqueMax;
var()	float				PitchDamping;

var()	float				RollTorqueTurnFactor;
var()	float				RollTorqueStrafeFactor;
var()	float				RollTorqueMax;
var()	float				RollDamping;

var() float       MaxRandForce;
var() float       RandForceInterval;

var() float				MaxPitchSpeed;

// Internal
var	float					TargetHeading;
var float					OldDeltaHeading;
var	float					TargetPitch;
var bool        	bHeadingInitialized;

var	float					OutputThrust;
var	float					OutputStrafe;
var	float					OutputRise;

var vector				RandForce;
var vector				RandTorque;
var float					AccumulatedTime;

struct VehicleStateFly
{
	var byte				ServerThrust;
	var	byte				ServerStrafe;
	var	byte				ServerRise;
	var int         ServerViewPitch;
	var int         ServerViewYaw;
	
	var byte				NitroCharge;
	var byte				Flags;
};

var VehicleStateFly MyVehicleStateFly, OldVehicleStateFly;

var()   array<vector>									FlyThrusterEffectOffset;
var()   array<rotator>								FlyThrusterEffectRotation;
var()   array<byte>										FlyThrusterEffectDynamicThrust;
var     array<NitroThruster>					FlyThrusterEffect;
var			class<NitroThruster>					FlyThrusterEffectClass;

var()		array<vector>									FlyStreamerEffectOffset;
var()		array<rotator>								FlyStreamerEffectRotation;
var			array<ONSAttackCraftStreamer>	FlyStreamerEffect;
var			class<ONSAttackCraftStreamer>	FlyStreamerEffectClass;

var()	range										FlyStreamerOpacityRamp;
var()	float										FlyStreamerOpacityChangeRate;
var()	float										FlyStreamerOpacityMax;
var		float										FlyStreamerCurrentOpacity;
var		bool										FlyStreamerActive;

// Shield
//==============================================================================
var byte											ShieldChargeRep, OldShieldChargeRep;


// Stunts
//==============================================================================
var		bool										bDoStuntInfo;
var		bool										bOldVehicleOnGround;

var		rotator									OldRotation;
var		vector									LastOnGroundLocation;
var		float										LastOnGroundTime;

var		float										InAirSpin; // Degrees
var		float										InAirPitch; // Degrees
var		float										InAirRoll; // Degrees
var		float										InAirTime; // Seconds
var		float										InAirDistance; // Meters

var		int											DaredevilPoints;

var()	float										DaredevilThreshInAirSpin;
var()	float										DaredevilThreshInAirPitch;
var()	float										DaredevilThreshInAirRoll;
var()	float										DaredevilThreshInAirTime;
var()	float										DaredevilThreshInAirDistance;
var()	class<LocalMessage>			DaredevilMessageClass;

//Fast Jump
//==============================================================================
var() bool			bAllowFastJump;
var() float     FastJumpForce;
var() float     FastJumpInterval;
var   float     LastFastJumpTime;

var   float     LastThrottle;
var   float     LastThrottleTurnOnTime;

//Karma declarations
//==============================================================================

struct KarmaVehicleState
{
	var vector					ChassisPosition;
	var Quat						ChassisQuaternion;
	var vector					ChassisLinVel;
	var vector					ChassisAngVel;
};

var KarmaVehicleState MyKarmaState, OldKarmaState;
var byte							UpdateNotifier;		
var KRigidBodyState		ChassisState;
var bool							bForceKarmaUpdateState;

var	float							VehicleMPH;

//velocity limits
var() float						DrivingVelocityLimit;
var() float						FlyingVelocityLimit;

var() float						NitroDrivingVelocityLimit;
var() float						NitroFlyingVelocityLimit;

var	float							DesiredVelocityLimit;
var	float							CurrentVelocityLimit;
var float							VelocityLimitTransition;

//force & torque from UpdateVehicle
var vector						NVVehicleForce;
var vector						NVVehicleTorque;

var()	float						StopThreshold;

//mode of the vehicle
enum EVehicleMode
{
	VM_Driving,
	VM_Flying
};

var EVehicleMode	VehicleMode, VehicleModeRep;
var bool					bVehicleInactive;
var bool					bNoModeSwitch;

//sounds
var sound DrivingIdleSound;
var sound DrivingStartUpSound;
var sound DrivingShutDownSound;
var byte  DrivingSoundVolume;
var float DrivingSoundRadius;

var sound FlyingIdleSound;
var sound FlyingStartUpSound;
var sound FlyingShutDownSound;
var byte  FlyingSoundVolume;
var float FlyingSoundRadius;

//icons
var Texture NitroIcon;
var Texture WeaponIcon;
var Texture RepairIcon;
var Texture ShieldIcon;

//user settings
var const string UserProfileName;
var localized string UserProfileMenuName;
var float UserBrakingMod;
var float UserBouncingMod;
var float UserSteeringMod;

replication
{	
	reliable if(bHasBeenAwake && Role == ROLE_Authority)
		UpdateNotifier, MyKarmaState, VehicleModeRep;
	
	reliable if ((bDriving || bDemoRecording) && Role == ROLE_Authority)	
		RepairsLeft, ShieldsLeft;
	
	reliable if ((bDriving || bDemoRecording) && bToggleableShield && Role == ROLE_Authority)	
		ShieldChargeRep;
						
	reliable if ((bDriving || bDemoRecording) && VehicleMode == VM_Driving && Role == ROLE_Authority)
		MyVehicleStateDrv;
		
	reliable if ((bDriving || bDemoRecording) && VehicleMode == VM_Flying && Role == ROLE_Authority)
		MyVehicleStateFly;
		
	reliable if (bNetInitial && Role == ROLE_Authority)
		NVClient, bAllowAirControl, bAllowChargingJump;
		
	reliable if (bNetInitial && bAllowChargingJump && Role == ROLE_Authority)
		JumpChargeTime, MaxJumpForce, MaxJumpSpin;
		
	reliable if (Role < Role_Authority)
		ServerNitroOn, ServerNitroOff, ServerRepair, ServerShield, ServerFastJump, ServerMeepMeep, ServerSetUserSettings;
	
	reliable if ((bDriving || bDemoRecording) && Role == ROLE_Authority)
		UserBrakingMod, UserBouncingMod, UserSteeringMod;
		
	reliable if (Role == ROLE_Authority)
		ClientAckRepair;
		
}

///////////////////////////////////////////
/////////////// CREATION //////////////////
///////////////////////////////////////////

simulated function PreBeginPlay()
{
	//set VehicleModeRep to VehicleMode
	//on the client as well
	VehicleModeRep = VehicleMode;
	InitMode();
	
	Super.PreBeginPlay();
	
	// Destroy if the mutator isn't active
	if (Role == ROLE_Authority)
	{
		if (NVClient == None)
		{
			Destroy();
			return;
		}
	}
}

simulated function PostNetBeginPlay()
{
  local int i;
  
	SetSounds(false);

	// Count the number of powered wheels on the car
	//apply wheel scale modifier
	NumPoweredWheels = 0.0;
	WheelsScale = WheelsScale * WheelScaleModifier;
	
	for(i = 0; i<Wheels.Length; i++)
	{
		NumPoweredWheels += 1.0;
		SetBoneScale(i, WheelScaleModifier, Wheels[i].BoneName);
		Wheels[i].WheelRadius *= WheelScaleModifier;	
	}
		
	Super.PostNetBeginPlay();
}

simulated event TeamChanged()
{
	local int i;
	
	Super(SVehicle).TeamChanged();
	
	if (bGhostOtherDrivers && Owner != Level.GetLocalPlayerController())
	{
		//add ghost skins
		for (i = 0; i < GhostSkins.Length; i++)
			Skins[i] = GhostSkins[i];
		
		bAcceptsProjectors = false;
		bUnlit = true;
		Style = STY_Translucent;
		
		if (Team == 0 && GhostRedSkin != None)
			Skins[0] = GhostRedSkin;
		else if (Team == 1 && GhostBlueSkin != None)
			Skins[0] = GhostBlueSkin;
	}
	else
	{
		bAcceptsProjectors = default.bAcceptsProjectors;
		bUnlit = default.bUnlit;
		Style = default.Style;
		
		if (bGhostOtherDrivers)
		{
			for (i = 0; i < default.Skins.Length; i++)
				Skins[i] = default.Skins[i];
		}
		
		if (Team == 0 && RedSkin != None)
			Skins[0] = RedSkin;
		if (Team == 1 && BlueSkin != None)
			Skins[0] = BlueSkin;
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

simulated function PrecacheAnnouncer(AnnouncerVoice V, bool bRewardSounds)
{
	if (bRewardSounds && !bSoundsPrecached)
		V.PrecacheSound('fender_bender');

	Super.PrecacheAnnouncer(V, bRewardSounds);
}

simulated function Destroyed()
{
  local int i;

	if(Level.NetMode != NM_DedicatedServer)
	{
		for(i = 0; i < Dust.Length; i++)
		  Dust[i].Destroy();

		if(bMakeBrakeLights)
		{
			if (BrakeLight[0] != None)
				BrakeLight[0].Destroy();
			
			if (BrakeLight[1] != None)
				BrakeLight[1].Destroy();
		}
	}

	//ensure no effects are in place
	RemoveShieldEffects();
	RemoveEMPEffects();
	DestroyPersistentEffects();
	DestroyNitroEffects();
	
  Super.Destroyed();
}

///////////////////////////////////////////
/////////////// NETWORKING ////////////////
///////////////////////////////////////////

simulated function VehicleStateReceived()
{
	Super.VehicleStateReceived();
	CheckState();
}

simulated function CheckState()
{		
	//check mode
	if (VehicleModeRep != VehicleMode)
		SwitchToMode(VehicleModeRep, false); //client has no sounds
	
	// If we have received a new car state, deal with it here.
	if (VehicleMode == VM_Driving)
		CheckStateDrv();
	else if (VehicleMode == VM_Flying)
		CheckStateFly();
	
	//check shield
	if (bToggleableShield && ShieldChargeRep != OldShieldChargeRep)
	{
		ShieldCharge = 100.0 * HalfRangeByteToFloat(ShieldChargeRep);
		OldShieldChargeRep = ShieldChargeRep;
	}
		
	//check karma
	if (MyKarmaState == OldKarmaState)
		return;
		
	ChassisState.Position = KRBVecFromVector(MyKarmaState.ChassisPosition);
	ChassisState.Quaternion = MyKarmaState.ChassisQuaternion;
	ChassisState.LinVel = KRBVecFromVector(0.1 * MyKarmaState.ChassisLinVel);
	ChassisState.AngVel = KRBVecFromVector(0.001 * MyKarmaState.ChassisAngVel);
	
	OldKarmaState = MyKarmaState;
	
	bForceKarmaUpdateState = true; // So KUpdateState will pass this in to update karma state.
	KWake(); //wake karma
}

simulated function CheckStateDrv()
{
	if (MyVehicleStateDrv == OldVehicleStateDrv)
		return;
	
	OutputPitch = RangeByteToFloat(MyVehicleStateDrv.ServerHandbrake);
	OutputHandbrake = (OutputPitch > 0.01);
	OutputBrake = HalfRangeByteToFloat(MyVehicleStateDrv.ServerBrake);
	OutputGas = HalfRangeByteToFloat(MyVehicleStateDrv.ServerGas);
	OutputSteering = RangeByteToFloat(MyVehicleStateDrv.ServerSteering);
	Gear = MyVehicleStateDrv.ServerGear;
	
	NitroCharge = 100.0 * HalfRangeByteToFloat(MyVehicleStateDrv.NitroCharge);
	bNitro = (MyVehicleStateDrv.Flags & NVSTATE_FLAG_NITRO) > 0;
	bShielded = (MyVehicleStateDrv.Flags & NVSTATE_FLAG_SHIELDED) > 0;
	bRcvrShielded = (MyVehicleStateDrv.Flags & NVSTATE_FLAG_RCVR_SHIELDED) > 0;
	bZapped	 = (MyVehicleStateDrv.Flags & NVSTATE_FLAG_ZAPPED) > 0;
	
	// We don't really need to send this
	if (bDriving && Level.NetMode == NM_Client)
		DriverViewYaw = Rotation.Yaw;
		
	OldVehicleStateDrv = MyVehicleStateDrv;
}

simulated function CheckStateFly()
{
	if (MyVehicleStateFly == OldVehicleStateFly)
		return;
	
	OutputThrust = RangeByteToFloat(MyVehicleStateFly.ServerThrust);
	OutputStrafe = RangeByteToFloat(MyVehicleStateFly.ServerStrafe);
	OutputRise = RangeByteToFloat(MyVehicleStateFly.ServerRise);
	DriverViewPitch = MyVehicleStateFly.ServerViewPitch;
	DriverViewYaw = MyVehicleStateFly.ServerViewYaw;
	
	NitroCharge = 100.0 * HalfRangeByteToFloat(MyVehicleStateFly.NitroCharge);
	bNitro = (MyVehicleStateFly.Flags & NVSTATE_FLAG_NITRO) > 0;
	bShielded = (MyVehicleStateFly.Flags & NVSTATE_FLAG_SHIELDED) > 0;
	bRcvrShielded = (MyVehicleStateFly.Flags & NVSTATE_FLAG_RCVR_SHIELDED) > 0;
	bZapped	 = (MyVehicleStateDrv.Flags & NVSTATE_FLAG_ZAPPED) > 0;		
	OldVehicleStateFly = MyVehicleStateFly;
}

simulated event bool KUpdateState(out KRigidBodyState newState)
{	
	local KRigidBodyState FixedState;
	local bool bOverriding;
	local vector LinVel;
	local float VelSize;
	
	//check netcode
	if(Role != ROLE_Authority && bForceKarmaUpdateState)
	{
		newState = ChassisState;
		bForceKarmaUpdateState = false;
		return true;
	}
	
	//check velocity
	KGetRigidBodyState(FixedState);
	LinVel = KRBVecToVector(FixedState.LinVel);
	VelSize = VSize(LinVel);
	
	if (VelSize > CurrentVelocityLimit)
	{
		FixedState.LinVel = KRBVecFromVector(LinVel / VelSize * CurrentVelocityLimit);
		newState = FixedState;
		bOverriding = true;
	}
	
	return bOverriding;
}

///////////////////////////////////////////
////////////////// OTHER //////////////////
///////////////////////////////////////////

simulated event SVehicleUpdateParams()
{
	Super.SVehicleUpdateParams();
	
	if (VehicleMode == VM_Driving)
		SVehicleUpdateParamsDrv();
	else if (VehicleMode == VM_Flying)
		SVehicleUpdateParamsFly();
		
	KParams.KFriction=default.KParams.KFriction;
}

simulated event SVehicleUpdateParamsDrv()
{
	local int i;
	local NitroVehicleWheel vw;

	DesiredVelocityLimit = DrivingVelocityLimit;

	KarmaParamsRBFull(KParams).bKStayUpright=false;
	KarmaParamsRBFull(KParams).bKAllowRotate=false;
	KarmaParamsRBFull(KParams).KLinearDamping=KarmaParamsRBFull(default.KParams).KLinearDamping;
	KarmaParamsRBFull(KParams).KAngularDamping=KarmaParamsRBFull(default.KParams).KAngularDamping;
	KarmaParamsRBFull(KParams).KImpactThreshold=KarmaParamsRBFull(default.KParams).KImpactThreshold;
	KarmaParamsRBFull(KParams).KActorGravScale=KarmaParamsRBFull(default.KParams).KActorGravScale;

	KSetStayUprightParams(0.0, 0.0);

	for(i=0; i<Wheels.Length; i++)
	{
		vw = NitroVehicleWheel(Wheels[i]);
		vw.Softness = WheelSoftness;
		vw.PenScale = InterpCurveEval(WheelPenScaleCurve, 0.0);
		vw.PenOffset = WheelPenOffset;
		vw.LongSlip = WheelLongSlip;
		vw.LatSlipFunc = WheelLatSlipFunc;
		vw.Restitution = WheelRestitution;
		vw.Adhesion = WheelAdhesion;
		vw.WheelInertia = WheelInertia;
		vw.LongFrictionFunc = WheelLongFrictionFunc;
		vw.LatFrictionFunc = WheelLatFrictionFunc;
		vw.HandbrakeFrictionFactor = WheelHandbrakeFriction;
		vw.HandbrakeSlipFactor = WheelHandbrakeSlip;
		vw.SuspensionTravel = WheelSuspensionTravel;
		vw.SuspensionOffset = WheelSuspensionOffset;
		vw.SuspensionMaxRenderTravel = WheelSuspensionMaxRenderTravel;
	}

	if(Level.NetMode != NM_DedicatedServer && bMakeBrakeLights)
	{
		for(i=0; i<2; i++)
		{
      if (BrakeLight[i] != None)
      {
				BrakeLight[i].SetBase(None);
				BrakeLight[i].SetLocation( Location + (BrakelightOffset[i] >> Rotation) );
				BrakeLight[i].SetBase(self);
				BrakeLight[i].SetRelativeRotation( rot(0,32768,0) );
				BrakeLight[i].Skins[0] = BrakeLightMaterial;
			}
		}
	}
}

simulated event SVehicleUpdateParamsFly()
{
	local int i;
	
	DesiredVelocityLimit = FlyingVelocityLimit;
	
	KarmaParamsRBFull(KParams).bKStayUpright=true;
	KarmaParamsRBFull(KParams).bKAllowRotate=true;
	KarmaParamsRBFull(KParams).KLinearDamping=0.0;
	KarmaParamsRBFull(KParams).KAngularDamping=0.0;
	KarmaParamsRBFull(KParams).KImpactThreshold=KarmaParamsRBFull(default.KParams).KImpactThreshold / 2.0;
	KarmaParamsRBFull(KParams).KActorGravScale=0.0;
	
	KSetStayUprightParams( UprightStiffness, UprightDamping );
	
	for(i=0; i<Wheels.Length; i++)
		Wheels[i].PenScale = InterpCurveEval(WheelPenScaleCurve, 0);
	
	if(Level.NetMode != NM_DedicatedServer && bMakeBrakeLights)
	{
		for(i=0; i<2; i++)
		{
      if (BrakeLight[i] != None)
      {
				BrakeLight[i].SetBase(None);
				BrakeLight[i].SetLocation( Location + (BrakelightOffset[i] >> Rotation) );
				BrakeLight[i].SetBase(self);
				BrakeLight[i].SetRelativeRotation( rot(0,32768,0) );
				BrakeLight[i].Skins[0] = BrakeLightMaterial;
			}
		}
	}
	
	//ensure the wheels doesn't apply torque to chassis
	for (i = 0; i < Wheels.Length; i++)
	{
		Wheels[i].ChassisTorque = 0.0;
		Wheels[i].DriveForce = 0.0;
		Wheels[i].Steer = 0.0;
	}
}

simulated event DrivingStatusChanged()
{	
	local PlayerController PC;
	local int i;

	PC = Level.GetLocalPlayerController();

	if (bDriving && PC != None && (PC.ViewTarget == None || !(PC.ViewTarget.IsJoinedTo(self))))
		bDropDetail = (Level.bDropDetail || (Level.DetailMode == DM_Low));
  else
		bDropDetail = False; 		

	if (bDriving)
	{			
		bVehicleInactive = false;
	
		if (Role == ROLE_Authority)
			RepairCooldownTime = Level.TimeSeconds;
		
		//load the keys - only for driver client
		if (PC != None && !bNoModeSwitch)
			MessageDeliveryTime = Level.TimeSeconds + 20;
					
		CreatePersistentEffects();
		
		ResetStunts();
		
		//we're on the client which has user settings
		if (PC != None && Owner == PC)
		{
			SendUserSettings();
			
			if (bGhostOtherDrivers)
			{	
				bAcceptsProjectors = default.bAcceptsProjectors;
				bUnlit = default.bUnlit;
				Style = default.Style;
				
				for (i = 0; i < default.Skins.Length; i++)
					Skins[i] = default.Skins[i];
						
				if (Team == 0 && RedSkin != None)
					Skins[0] = RedSkin;
				else if (Team == 1 && BlueSkin != None)
					Skins[0] = BlueSkin;
			}
		}
	}
	else
	{	
		if (bGhostOtherDrivers)
		{	
			for (i = 0; i < GhostSkins.Length; i++)
				Skins[i] = GhostSkins[i];
			
			bAcceptsProjectors = false;
			bUnlit = true;
			Style = STY_Translucent;
								
			if (Team == 0 && GhostRedSkin != None)
				Skins[0] = GhostRedSkin;
			else if (Team == 1 && GhostBlueSkin != None)
				Skins[0] = GhostBlueSkin;

		}
		
		bVehicleInactive = true;
					
		//turn it off on the server
		NitroOff();
					
		//reset nitro state to off everywhere
		ResetNitroState();
				
		//destroy effects
		DestroyPersistentEffects();
				
		//put myself back to default mode
		//do this directly on the client as well
		if (!bNoModeSwitch) 
			SwitchToMode(default.VehicleMode, false);
	}
}        

simulated function SpecialCalcFirstPersonView(PlayerController PC, out actor ViewActor, out vector CameraLocation, out rotator CameraRotation )
{
	if (VehicleMode != VM_Flying)
	{
		Super.SpecialCalcFirstPersonView(PC, ViewActor, CameraLocation, CameraRotation);
		return;
	}
	
	ViewActor = self;
	CameraLocation = Location + (FPCamPos >> Rotation);
}

simulated exec function NitroOn()
{
	ServerNitroOn();
}

simulated exec function NitroOff()
{
	ServerNitroOff();
}

simulated exec function Repair()
{
	ServerRepair();		
}

simulated function ClientAckRepair()
{
	if (Level.NetMode == NM_Client)
		RepairCooldownTime = Level.TimeSeconds + 2;
}

simulated exec function Shield()
{
	ServerShield();
}

simulated exec function MeepMeep()
{
	ServerMeepMeep();
}

simulated exec function FastJump()
{
	ServerFastJump();
}

simulated exec function SetUserSteering(float Steering)
{
	SetUserSettings(Steering, -1.0, -1.0);
}

simulated exec function SetUserBraking(float Braking)
{
	SetUserSettings(-1.0, Braking ,-1.0);
}

simulated exec function SetUserBouncing(float Bouncing)
{
	SetUserSettings(-1.0, -1.0, Bouncing);
}

simulated function SetUserSettings(float Steering, float Braking, float Bouncing)
{
	ServerSetUserSettings(Steering, Braking, Bouncing);
}

function ProcessInput()
{
	if (Driver == None)
		return;
	
	if (bNitro)
		RealThrottle = 1.00;
	else if (bZapped)
		RealThrottle = 0.00;
	else
		RealThrottle = Throttle;
	
	if (VehicleMode == VM_Driving)
		ProcessInputDrv();
	else if (VehicleMode == VM_Flying)
		ProcessInputFly();
}

// INPUT: Velocity, bIsInverted, StopThreshold, HandbrakeThresh, RealThrottle, Driver, ActualSteering, bIsDriving, OutputHandbrake, EngineRPM
// OUTPUT: OutputHandbrake, OutputBrake, bIsDriving, OutputGas, Gear
function ProcessInputDrv()
{
	local bool bReverse;
	local float MyForwardVel;

	if(bIsInverted)
		MyForwardVel = 2.0 * StopThreshold;
	else
		MyForwardVel = ForwardVel;

	bReverse = false;

	if(RealThrottle > 0.01) // pressing forwards
	{		
		if(MyForwardVel < -StopThreshold) // going backwards - so brake first
		{
			bReverse = true;
			OutputBrake = Abs(RealThrottle);
			bIsDriving = false;
		}
		else // stopped or going forwards, so drive
		{			
			OutputBrake = 0.0;
			bIsDriving = true;
		}
	}
	else if(RealThrottle < -0.01) // pressing backwards
	{
		// We have to release the brakes and then press reverse again to go into reverse
		// Also, we can only go into reverse once the engine has slowed down.
		if(MyForwardVel < StopThreshold && bIsDriving == false)
		{
			bReverse = true;
			OutputBrake = 0.0;
		}
		else // otherwise, we are going forwards, or still holding brake, so just brake
		{
			if ( (MyForwardVel >= StopThreshold) || IsHumanControlled() )
				OutputBrake = Abs(RealThrottle);

			bIsDriving = false;
		}
	}
	else // not pressing either
	{
		// If stationary, stick brakes on
		if(Abs(MyForwardVel) < StopThreshold)
		{
			OutputBrake = 1.0;
			bIsDriving = false;
		}
		else if(MyForwardVel < -StopThreshold) // otherwise, coast (but keep it in reverse if we're going backwards!)
		{
			bReverse = true;
			OutputBrake = 0.0;
			bIsDriving = false;
		}
		else
		{
			OutputBrake = 0.0;
			bIsDriving = false;
		}
	}

	OutputPitch = Rise;
	OutputHandbrake = Rise > 0.0;
	OutputSteering = Steering;

	if (OutputHandbrake)
		OutputBrake = Abs(RealThrottle);

	// If there is any brake, dont throttle.
	if(OutputBrake > 0.0)
		OutputGas = 0.0;
	else
		OutputGas = Abs(RealThrottle);

	ChangeGear(bReverse);
	KWake();
}

function ProcessInputFly()
{
	local rotator ViewRot;
	
	if (bZapped)
	{
		OutputThrust = 0.0;
		OutputStrafe = 0.0;
		OutputRise = 0.0;
	}
	else
	{
		OutputThrust = RealThrottle;
		OutputStrafe = Steering;
		OutputRise = Rise;
	}
	
	if (Controller != None)
	{
		if (IsHumanControlled())
		{			
			DriverViewPitch = Controller.Rotation.Pitch;
			DriverViewYaw = Controller.Rotation.Yaw;
		}
		else
		{
			ViewRot = Rotator(Controller.FocalPoint - Location);
			DriverViewPitch = ViewRot.Pitch;
			DriverViewYaw = ViewRot.Yaw;
		}
	}
	else
	{
		DriverViewPitch = Rotation.Pitch;
		DriverViewYaw = Rotation.Yaw;
	}

	KWake();
}

function ServerNitroOn()
{
	if (!bZapped && !bNitro && NitroCharge > NitroActivationThreshold)
	{
		bNitro = true;		
		PlaySound(Sound'GameSounds.Combo.ComboActivated',SLOT_None,0.7);
	}
}

function ServerNitroOff()
{
	if (bNitro)
		bNitro = false;
}

function ServerRepair()
{
	if (!bZapped && !bNitro && bCanRepair && RepairsLeft > 0 && NitroCharge >= RepairCost && Level.TimeSeconds > RepairCooldownTime)
	{
		if (Health == HealthMax)
			return;
		
		Health = Min(HealthMax, Health + RepairAmount);			
		NitroCharge -= RepairCost;
		PlaySound(Sound'PickupSounds.LaserPickup', SLOT_None, 0.7);
		RepairsLeft--;
		RepairCooldownTime = Level.TimeSeconds + 2;
		ClientAckRepair();
	}
}

function ServerShield()
{
	if (bCanShield)
	{
		if (Level.NetMode != NM_Standalone && NumPassengers() < MinimunShieldPassengers)
		{
			if (Level.TimeSeconds > NextShieldActivation)
			{
				if (Controller != None && Controller.IsA('PlayerController'))
					PlayerController(Controller).ReceiveLocalizedMessage(class'NitroVehiclesSOLShieldMessage', MinimunShieldPassengers);
						
				NextShieldActivation = Level.TimeSeconds + 1.0;
			}
			
			return;
		}
		
		if (!bToggleableShield && !bNitro && !bZapped && ShieldsLeft > 0 && NitroCharge >= ShieldCost && Level.TimeSeconds > ShieldExpirationTime)
		{
			PlaySound(Sound'ONSVehicleSounds-S.PowerNode.PwrNodeBuild02', SLOT_None, 0.7);
			ShieldExpirationTime = Level.TimeSeconds + ShieldDuration;
			NitroCharge -= ShieldCost;
			bShielded = true;	
			ShieldsLeft--;
		}
		else if (bToggleableShield)
		{
			if (!bShielded && !bNitro && !bZapped && ShieldCharge >= ShieldCost && Level.TimeSeconds > NextShieldActivation)
			{
				PlaySound(Sound'ONSVehicleSounds-S.PowerNode.PwrNodeBuild02', SLOT_None, 0.7);
				ShieldExpirationTime = Level.TimeSeconds + ShieldDuration;
				ShieldCharge -= ShieldCost;
				bShielded = true;	
			}
			else if (bShielded)
			{
				bShielded = false;
				NextShieldActivation = Level.TimeSeconds + 1.0;
			}
		}
	}
}

function ServerRcvrShield()
{
	if (Level.TimeSeconds > ShieldExpirationTime)
	{
		PlaySound(Sound'ONSVehicleSounds-S.PowerNode.whooshthunk', SLOT_None, 0.7);
		ShieldExpirationTime = Level.TimeSeconds + RcvrShieldDuration;
		bShielded = true;
		bRcvrShielded = true;
	}
}

function ServerZap()
{
	local int i;
	
	if (!bZapped && !bShielded)
	{
		bZapped = true;
		bNitro = false;
		ZapExpirationTime = Level.TimeSeconds + ZapDuration;
		PlaySound(Sound'XEffects.LightningSound', SLOT_None, 0.7);
		
		StopWeaponFiring();
		
		for (i = 0; i < WeaponPawns.Length; i++)
		{
			if (WeaponPawns[i] != None)
				WeaponPawns[i].StopWeaponFiring();
		}
	}
}

function ServerMeepMeep()
{
	if (bZapped)
		return;
	
	if( (Level.TimeSeconds - LastHornTime > HornInterval) )
	{
		LastHornTime = Level.TimeSeconds;
		PlaySound(Sound'MeepMeep2',SLOT_None, 3.5*TransientSoundVolume,, 800);
	}
}

function ServerFastJump()
{
	local vector Grav;
	
	if (!bAllowFastJump || VehicleMode != VM_Driving || !bVehicleOnGround || (Level.TimeSeconds - LastFastJumpTime < FastJumpInterval))
		return;
	
	Grav = -1 * PhysicsVolume.Gravity;
	Grav /= VSize(Grav);
		
	LastFastJumpTime = Level.TimeSeconds;
	KAddImpulse(FastJumpForce * Grav, vect(0,0,0), '');
	
	if(JumpSound != None)
		PlaySound(JumpSound,, 2.5 * TransientSoundVolume);
}

function ServerChargingJump(vector X, vector Y, vector Z)
{
	local vector Grav;
	
	if (bVehicleOnGround)
	{
		Grav = -1 * PhysicsVolume.Gravity;
		Grav /= VSize(Grav);
		
		KAddImpulse(1.0 * JumpForce * Grav, vect(0,0,0), '');
		KAddAngularImpulse(JumpSpin * Z);
	}
}

function RegenDriver(int RegenAmount)
{
	local Shader ShieldShader;

	if (Team == 0)
		ShieldShader = Shader'RedShieldSV';
	else
		ShieldShader = Shader'ShieldSV';
	
	if (Driver != None)
	{
		Driver.Health = Min(Driver.Health + RegenAmount, Driver.HealthMax);
		PlaySound(Sound'DriverRegen', SLOT_None, 0.7);
		
		if (!Driver.bHidden)
			ForceSetOverlayMaterial(Driver, ShieldShader, 1.0);	
	}
}

function RegenNitro(float RegenAmount)
{
	NitroCharge = FMin(NitroCharge + RegenAmount, 100);
}

function KillNitro(int KillAmount)
{
	NitroCharge = FMax(NitroCharge - KillAmount, 0);
}

simulated final function SendUserSettings()
{
	local int i;
	
	//load user settings on the client and send it to the server
	if (UserProfileName == "" || NVClient == None || NVClient.MyInteraction == None || NVClient.MyInteraction.MySettings == None)
		return;
		
	for (i = 0; i < 10; i++)
	{
		if (NVClient.MyInteraction.MySettings.VehicleProfiles[i].ProfileName == UserProfileName)
		{
			if (NVClient.MyInteraction.MySettings.VehicleProfiles[i].Steering == UserSteeringMod &&
					NVClient.MyInteraction.MySettings.VehicleProfiles[i].Braking == UserBrakingMod &&
					NVClient.MyInteraction.MySettings.VehicleProfiles[i].Bouncing == UserBouncingMod)
			{
				return;
			}
			
			SetUserSettings(NVClient.MyInteraction.MySettings.VehicleProfiles[i].Steering,
											NVClient.MyInteraction.MySettings.VehicleProfiles[i].Braking,
											NVClient.MyInteraction.MySettings.VehicleProfiles[i].Bouncing);
			break;
		}
	}
}

function ServerSetUserSettings(float Steering, float Braking, float Bouncing)
{
	if (Steering > 0)
		UserSteeringMod = FClamp(Steering, 0.50, 1.50);
	
	if (Braking > 0)
		UserBrakingMod = FClamp(Braking, 0.50, 1.50);
		
	if (Bouncing > 0)
		UserBouncingMod = FClamp(Bouncing, 0.50, 1.50);
}

function ServerPlayHorn(int HornIndex)
{
	if (bZapped)
		return;
	
	if( (Level.TimeSeconds - LastHornTime > HornInterval) && (HornIndex >= 0) && (HornIndex < HornSounds.Length) )
	{	
		LastHornTime = Level.TimeSeconds;
		if (HornIndex < HornSounds.Length)
			PlaySound( HornSounds[HornIndex], SLOT_None, 3.5*TransientSoundVolume,, 800);
	}
}

function bool PlaceExitingDriver()
{
  local int i,j;
  local Vector tryPlace,Extent,HitLocation,HitNormal,ZOffset,RandomSphereLoc;
  local float BestDir,NewDir;
  local bool bTrace0,bTrace1;
  local array<Vector> PreferredPositions;
  local array<Vector> SecondaryPositions;

  if ( Driver == None )
    return false;
  
  Extent = Driver.Default.CollisionRadius * vect(1.00,1.00,0.00);
  Extent.Z = Driver.Default.CollisionHeight;
  ZOffset = Driver.Default.CollisionHeight * vect(0.00,0.00,1.00);
  
  if ( VSize(Velocity) > 100 )
  {
    tryPlace = Normal(Velocity Cross vect(0.00,0.00,1.00)) * (CollisionRadius + Driver.Default.CollisionRadius) * 1.25;
    if ( (Controller != None) && (Controller.DirectionHint != vect(0.00,0.00,0.00)) )
    {
      if ( tryPlace Dot Controller.DirectionHint < 0 )
        tryPlace *= -1;
    }
    
    bTrace0 = Trace(HitLocation,HitNormal,Location + tryPlace + ZOffset,Location + ZOffset,False,Extent) == None;
    bTrace1 = Trace(HitLocation,HitNormal,Location - tryPlace + ZOffset,Location + ZOffset,False,Extent) == None;
   
    if ( bTrace0 && bTrace1 )
    {
      bTrace0 = Trace(HitLocation,HitNormal,Location + tryPlace + ZOffset - vect(0.00,0.00,750.00),Location + tryPlace + ZOffset,False,Extent) == None;
      bTrace1 = Trace(HitLocation,HitNormal,Location - tryPlace + ZOffset - vect(0.00,0.00,750.00),Location - tryPlace + ZOffset,False,Extent) == None;
      
      if ( bTrace0 == bTrace1 )
      {
        if ( Driver.SetLocation(Location + tryPlace + ZOffset) )
          return true;
        else if ( Driver.SetLocation(Location - tryPlace + ZOffset) )
          return true;
      } 
      else 
      {
        if ( bTrace0 )
        {
          if ( Driver.SetLocation(Location - tryPlace + ZOffset) )
            return true;
          else if ( Driver.SetLocation(Location + tryPlace + ZOffset) )
            return true;
        }
      }
    } 
    else 
    {
      if ( bTrace0 )
      {
        if ( Driver.SetLocation(Location + tryPlace + ZOffset) )
          return true;
      } 
      else if ( bTrace1 )
      {
        if ( Driver.SetLocation(Location - tryPlace + ZOffset) )
          return true;
      }     
    }
  }
  
  if ( (Controller != None) && (Controller.DirectionHint != vect(0.00,0.00,0.00)) )
  {
    tryPlace = Location;
    BestDir = 0.0;

    for (i = 0; i < ExitPositions.Length; i++)
    {
      NewDir = Normal(ExitPositions[i] - Location) Dot Controller.DirectionHint;
      if ( NewDir > BestDir )
      {
        BestDir = NewDir;
        tryPlace = ExitPositions[i];
      }
    }
    
    Controller.DirectionHint = vect(0.00,0.00,0.00);
    if ( tryPlace != Location )
    {
      if ( bRelativeExitPos )
      {
        if ( ExitPositions[0].Z != 0 )
          ZOffset = vect(0.00,0.00,1.00) * ExitPositions[0].Z;
        else 
          ZOffset = Driver.Default.CollisionHeight * vect(0.00,0.00,2.00);
        
        tryPlace = Location + (tryPlace - ZOffset >> Rotation) + ZOffset;
       
        if ( (Trace(HitLocation,HitNormal,tryPlace,Location + ZOffset,False,Extent) == None) && Driver.SetLocation(tryPlace) )
          return true;
        
      } 
      else if ( Driver.SetLocation(tryPlace) )
      	return true;
      
    }
  }
  
  if ( !bRelativeExitPos )
  {
    for (i = 0; i < ExitPositions.Length; i++)
    {
      if ( (Trace(HitLocation,HitNormal,ExitPositions[i] - vect(0.00,0.00,750.00),ExitPositions[i],False,Extent) == None) )
      {
        SecondaryPositions.Length = SecondaryPositions.Length + 1;
        SecondaryPositions[SecondaryPositions.Length - 1] = ExitPositions[i];
      } 
      else 
      {
        PreferredPositions.Length = PreferredPositions.Length + 1;
        PreferredPositions[PreferredPositions.Length - 1] = ExitPositions[i];
      }
    }
    

    for (i = 0; i < PreferredPositions.Length; i++)
    {
      tryPlace = PreferredPositions[i];
      if ( Driver.SetLocation(tryPlace) )
        return true;
     
      for (j = 0; j < 10; j++ )
      {
        RandomSphereLoc = VRand() * 200 * FMax(FRand(),0.5);
        RandomSphereLoc.Z = Extent.Z * FRand();
        if ( Trace(HitLocation,HitNormal,tryPlace + RandomSphereLoc,tryPlace,False,Extent) == None )
        {
          if ( Driver.SetLocation(tryPlace + RandomSphereLoc) )
            return true;
          
        } 
        else 
        {
          if ( Driver.SetLocation(HitLocation) )
            return true;
        }
      }
      
    }
    
    for (i = 0; i < SecondaryPositions.Length; i++)
    {
      tryPlace = SecondaryPositions[i];
      if ( Driver.SetLocation(tryPlace) )
        return True;

      for (j = 0; j < 10; j++ )
      {
        RandomSphereLoc = VRand() * 200 * FMax(FRand(),0.5);
        RandomSphereLoc.Z = Extent.Z * FRand();
        if ( Trace(HitLocation,HitNormal,tryPlace + RandomSphereLoc,tryPlace,False,Extent) == None )
        {
          if ( Driver.SetLocation(tryPlace + RandomSphereLoc) )
            return true;
        } 
        else 
        {
          if ( Driver.SetLocation(HitLocation) )
            return true;
        }
      }
    }
  }
  
  for (i = 0; i < ExitPositions.Length; i++)
  {
    if ( ExitPositions[0].Z != 0 )
      ZOffset = vect(0.00,0.00,1.00) * ExitPositions[0].Z;
    else
      ZOffset = Driver.Default.CollisionHeight * vect(0.00,0.00,2.00);
    
    tryPlace = Location + (ExitPositions[i] - ZOffset >> Rotation) + ZOffset;
    
    if ( Trace(HitLocation,HitNormal,tryPlace,Location + ZOffset,False,Extent) != None )
      continue;
    
    if ( Trace(HitLocation,HitNormal,tryPlace - vect(0.00,0.00,750.00),tryPlace,False,Extent) == None )
    {
      SecondaryPositions.Length = SecondaryPositions.Length + 1;
      SecondaryPositions[SecondaryPositions.Length - 1] = tryPlace;
    } 
    else 
    {
      PreferredPositions.Length = PreferredPositions.Length + 1;
      PreferredPositions[PreferredPositions.Length - 1] = tryPlace;
    }
  }
  
  for (i = 0; i < PreferredPositions.Length; i++)
  {
    if ( Driver.SetLocation(PreferredPositions[i]) )
      return true;
  }
  
  for (i = 0; i < SecondaryPositions.Length; i++)
  {
    if ( Driver.SetLocation(SecondaryPositions[i]) )
    	return true;
  }
  
  return false;
}

event RanInto(Actor Other)
{
	local vector Momentum;
	local float Speed;

	if (Pawn(Other) == None || Vehicle(Other) != None || Other == Instigator || Other.Role != ROLE_Authority)
		return;

	Speed = VSize(Velocity);
	if (Speed > MinRunOverSpeed)
	{
		Momentum = Velocity * 0.25 * Other.Mass;

		if (Controller != None && Controller.SameTeamAs(Pawn(Other).Controller))
			Momentum += Speed * 0.25 * Other.Mass * Normal(Velocity cross vect(0,0,1));
		if (RanOverSound != None)
			PlaySound(RanOverSound,,TransientSoundVolume*2.5);

		//only damage Pawn if we're not flipping
		if (FlipTimeLeft > 0)
    	Other.TakeDamage(0, Instigator, Other.Location, Momentum, RanOverDamageType);
    else
    	Other.TakeDamage(int(Speed * 0.075), Instigator, Other.Location, Momentum, RanOverDamageType);
	}
}

//this function ensures that everything is in initial state
//called only when the driver leaves the vehicle
//also set replicated variables on the client here autonomously
simulated function ResetNitroState()
{
	DestroyNitroEffects();

	bWasNitro = false;
	bNitro = false;
	
	TorqueCurve = NormalTorqueCurve;
}

simulated function CreatePersistentEffects()
{
	local int i;
	local Coords WheelCoords;
	
	if (Level.NetMode != NM_DedicatedServer)
	{
		//first, ensure they are dead
		DestroyPersistentEffects();
		
		if (bHidden)
			return; //no effects for hidden vehicle
		
		if (!bDropDetail)
		{
			Dust.length = Wheels.length;
				
			for(i = 0; i < Wheels.Length; i++)
			{
				if (Dust[i] == None)
				{
					// Create wheel dust emitters.
					WheelCoords = GetBoneCoords(Wheels[i].BoneName);
					Dust[i] = spawn(class'ONSDirtSlipEffect', self,, WheelCoords.Origin + ((vect(0,0,-1) * Wheels[i].WheelRadius) >> Rotation));
					Dust[i].SetBase(self);
					Dust[i].SetDirtColor( Level.DustColor );
				}
			}
				
			SkidEffect.Length = Wheels.Length;
			for (i = 0; i < Wheels.Length; i++)
				if (SkidEffect[i] == None)
				{
					WheelCoords = GetBoneCoords(Wheels[i].BoneName);
					SkidEffect[i] = Spawn(class'NitroSkid',self,, WheelCoords.Origin + ((vect(0,0,-1) * Wheels[i].WheelRadius) >> Rotation));
					SkidEffect[i].SetBase(self);
				}
				
			if(bMakeBrakeLights)
			{
				for(i = 0; i < 2; i++)
					if (BrakeLight[i] == None)
					{
						BrakeLight[i] = spawn(class'ONSBrakelightCorona', self,, Location + (BrakeLightOffset[i] >> Rotation) );
						BrakeLight[i].SetBase(self);
						BrakeLight[i].SetRelativeRotation( rot(0,32768,0) ); // Point lights backwards.
						BrakeLight[i].Skins[0] = BrakeLightMaterial;
					}
			}
		}
		
		if (VehicleMode == VM_Flying)
		{
			if (!bDropDetail)
			{
				FlyThrusterEffect.Length = FlyThrusterEffectOffset.Length;
				
				for(i = 0; i < FlyThrusterEffect.Length; i++)
				{
					FlyThrusterEffect[i] = spawn(FlyThrusterEffectClass, self,, Location + (FlyThrusterEffectOffset[i] >> Rotation) );
					FlyThrusterEffect[i].SetBase(self);
					FlyThrusterEffect[i].SetRelativeRotation( FlyThrusterEffectRotation[i] );
				}
			
				FlyStreamerEffect.Length = FlyStreamerEffectOffset.Length;
			
				for(i = 0; i<FlyStreamerEffect.Length; i++)
				{
					FlyStreamerEffect[i] = spawn(FlyStreamerEffectClass, self,, Location + (FlyStreamerEffectOffset[i] >> Rotation) );
					FlyStreamerEffect[i].SetBase(self);
					FlyStreamerEffect[i].SetRelativeRotation( FlyStreamerEffectRotation[i] );
				}
			}
		}
	}
}

simulated function DestroyPersistentEffects()
{
	local int i;
		
	if (Level.NetMode != NM_DedicatedServer)
	{
		for(i = 0; i < SkidEffect.Length; i++)
			if (SkidEffect[i] != None)
				SkidEffect[i].Destroy();
			
		SkidEffect.Length = 0;
		
		for(i = 0; i < Dust.Length; i++)
			if (Dust[i] != None)
				Dust[i].Destroy();
			
		Dust.Length = 0;
		
		if(bMakeBrakeLights)
		{
			for(i = 0; i < 2; i++)
				if (BrakeLight[i] != None)
					BrakeLight[i].Destroy();
		}
		
		if (VehicleMode == VM_Flying)
		{
			for(i = 0; i < FlyThrusterEffect.Length; i++)
				if (FlyThrusterEffect[i] != None)
					FlyThrusterEffect[i].Destroy();
			
			FlyThrusterEffect.Length = 0;		
		
			for(i = 0; i<FlyStreamerEffect.Length; i++)
				if (FlyStreamerEffect[i] != None)
				{
					FlyStreamerEffect[i].SetBase(None);
					FlyStreamerEffect[i].Destroy();
				}
			
			FlyStreamerEffect.Length = 0;
		}
	}
}

simulated function CreateNitroEffects()
{
	local int i;
	
	if (Level.NetMode != NM_DedicatedServer)
	{		
		//first, ensure they are dead
		DestroyNitroEffects();
	
		if (bHidden)
			return; //no effects for hidden vehicle
	
		if (!bDropDetail)
		{
			NitroThrusterEffect.Length = NitroThrusterEffectOffset.Length;
			
			for(i = 0; i < NitroThrusterEffect.Length; i++)
			{
				NitroThrusterEffect[i] = spawn(class'NitroThruster', self,, Location + (NitroThrusterEffectOffset[i] >> Rotation) );
				NitroThrusterEffect[i].SetBase(self);
				NitroThrusterEffect[i].SetRelativeRotation( NitroThrusterEffectRotation[i] );
			}
		
			NitroTrailEffect.Length = NitroTrailEffectOffset.Length;
		
			for(i = 0; i<NitroTrailEffect.Length; i++)
			{
				NitroTrailEffect[i] = spawn(class'NitroTrail', self,, Location + (NitroTrailEffectOffset[i] >> Rotation) );
				NitroTrailEffect[i].SetBase(self);
				NitroTrailEffect[i].SetRelativeRotation( NitroTrailEffectRotation[i] );
			}
			
			OldNitroTrailOpacity = -2;
		}
		
		SoundEffect = Spawn(class'NitroSound',self,,Location);
		SoundEffect.SetBase(self);
	}
}

simulated function DestroyNitroEffects()
{
	local int i;

	if (Level.NetMode != NM_DedicatedServer)
	{		
		for(i = 0; i < NitroThrusterEffect.Length; i++)
			if (NitroThrusterEffect[i] != None)
				NitroThrusterEffect[i].Destroy();
		
		NitroThrusterEffect.Length = 0;		
	
		for(i = 0; i<NitroTrailEffect.Length; i++)
			if (NitroTrailEffect[i] != None)
			{
				NitroTrailEffect[i].SetBase(None);
				NitroTrailEffect[i].SmoothKill();
				NitroTrailEffect[i] = None;
			}
		
		NitroTrailEffect.Length = 0;
		
		if (SoundEffect != None)
		{
			SoundEffect.Destroy();
			SoundEffect = None;
		}
	}
}

//overlay is replicated - so do it on the server
static simulated function ForceSetOverlayMaterial(Actor Other, Material mat, float time)
{
	Other.OverlayMaterial = mat;
	Other.OverlayTimer = time;	
	Other.ClientOverlayTimer = Other.OverlayTimer;
	Other.ClientOverlayCounter = Other.OverlayTimer;
	Other.NetUpdateTime = Other.Level.TimeSeconds - 1;
}

simulated function MakeEMPEffects()
{
	local int i;
	local Shader ZapShader;

	ZapShader = Shader'XGameShaders.LightningHit';
	
	ForceSetOverlayMaterial(self, ZapShader, ZapDuration);	
	
	//weapons
	for(i = 0; i < Weapons.Length; i++)
	{
		if (Weapons[i] != None)
			ForceSetOverlayMaterial(Weapons[i], ZapShader, ZapDuration);	
	}
	
	//also for passenger guns
	for(i = 0; i < WeaponPawns.Length; i++)
	{
		if (WeaponPawns[i] != None && WeaponPawns[i].Gun != None)
			ForceSetOverlayMaterial(WeaponPawns[i].Gun, ZapShader, ZapDuration);
	}
	
	//on client set also shield expiration time
	if (Level.NetMode == NM_Client)
		ZapExpirationTime = Level.TimeSeconds + ZapDuration;
}

//networking ffs
simulated function RemoveEMPEffects()
{
	local int i;
	
	ForceSetOverlayMaterial(self, None, 0.0);
	
	//weapons
	for(i = 0; i < Weapons.Length; i++)
	{
		if (Weapons[i] != None)
			ForceSetOverlayMaterial(Weapons[i], None, 0.0);
	}
	
	//also for passenger guns
	for(i = 0; i < WeaponPawns.Length; i++)
	{
		if (WeaponPawns[i] != None && WeaponPawns[i].Gun != None)
			ForceSetOverlayMaterial(WeaponPawns[i].Gun, None, 0.0);
	}
}

simulated function MakeShieldEffects()
{
	local int i;
	local Shader ShieldShader;

	if (Team == 0)
		ShieldShader = Shader'RedShieldSV';
	else
		ShieldShader = Shader'ShieldSV';
	
	ForceSetOverlayMaterial(self, ShieldShader, ShieldDuration);	
	
	//weapons
	for(i=0; i < Weapons.Length; i++)
	{
		if (Weapons[i] != None)
			ForceSetOverlayMaterial(Weapons[i], ShieldShader, ShieldDuration);	
	}
	
	//also for passenger guns
	for(i = 0; i < WeaponPawns.Length; i++)
	{
		if (WeaponPawns[i] != None && WeaponPawns[i].Gun != None)
			ForceSetOverlayMaterial(WeaponPawns[i].Gun, ShieldShader, ShieldDuration);
	}
	
	//on client set also shield expiration time
	if (Level.NetMode == NM_Client)
		ShieldExpirationTime = Level.TimeSeconds + ShieldDuration;
}

simulated function MakeRcvrShieldEffects()
{
	local int i;
	
	ForceSetOverlayMaterial(self, SpawnOverlay[Team], RcvrShieldDuration);	
	
	//weapons
	for(i=0; i < Weapons.Length; i++)
	{
		if (Weapons[i] != None)
			ForceSetOverlayMaterial(Weapons[i], SpawnOverlay[Team], RcvrShieldDuration);	
	}
	
	//also for passenger guns
	for(i=0; i < WeaponPawns.Length; i++)
	{
		if (WeaponPawns[i] != None && WeaponPawns[i].Gun != None)
			ForceSetOverlayMaterial(WeaponPawns[i].Gun, SpawnOverlay[Team], RcvrShieldDuration);
	}
	
	//on client set also shield expiration time
	if (Level.NetMode == NM_Client)
		ShieldExpirationTime = Level.TimeSeconds + RcvrShieldDuration;
}

//networking ffs
simulated function RemoveShieldEffects()
{
	local int i;
	
	ForceSetOverlayMaterial(self, None, 0.0);
	
	//weapons
	for(i=0; i < Weapons.Length; i++)
	{
		if (Weapons[i] != None)
			ForceSetOverlayMaterial(Weapons[i], None, 0.0);
	}
	
	//also for passenger guns
	for(i=0; i < WeaponPawns.Length; i++)
	{
		if (WeaponPawns[i] != None && WeaponPawns[i].Gun != None)
			ForceSetOverlayMaterial(WeaponPawns[i].Gun, None, 0.0);
	}
}

function AdjustDriverDamage(out int Damage, Pawn InstigatedBy, Vector HitLocation, out Vector Momentum, class<DamageType> DamageType)
{	
	if (bShielded)
	{
		Damage = 0;
		Momentum = vect(0,0,0);
	}
		
	Super.AdjustDriverDamage(Damage, InstigatedBy, HitLocation, Momentum, DamageType);
}

function TakeDamage(int Damage, Pawn instigatedBy, Vector Hitlocation, Vector Momentum, class<DamageType> DamageType)
{
	if (bShielded)
	{
		Damage *= 0.5;
		Momentum *= 0.1;
		PlaySound(sound'WeaponSounds.ArmorHit', SLOT_Pain,2*TransientSoundVolume,,400);
	}
		
	if (ClassIsChildOf(DamageType, class'DamTypeNitroEMP') && Damage > 0 && ( (instigatedBy == None) || !Level.Game.bTeamGame || (GetTeamNum() != instigatedBy.GetTeamNum()) ) )
	{
		Damage = 0;
		Momentum = vect(0,0,0);
		ServerZap();
	}
	
	Super.TakeDamage(Damage,instigatedBy,Hitlocation,Momentum,DamageType);	
}

function DriverRadiusDamage(float DamageAmount, float DamageRadius, Controller EventInstigator, class<DamageType> DamageType, float Momentum, vector HitLocation)
{
	if (bShielded)
	{
		DamageAmount *= 0.5;
		Momentum *= 0.1;
	}
	
	Super.DriverRadiusDamage(DamageAmount, DamageRadius, EventInstigator, DamageType, Momentum, HitLocation);
}

simulated event OnDaredevil()
{
	local PlayerController PC;
	local TeamPlayerReplicationInfo PRI;

	PC = PlayerController(Controller);
	if (PC != None)
	{
		if (Level.NetMode != NM_DedicatedServer)
		{
			PC.ReceiveLocalizedMessage(DaredevilMessageClass, 0, None, None, self);
			PC.ReceiveLocalizedMessage(DaredevilMessageClass, 1, None, None, self);
		}

		if (Role == ROLE_Authority)
		{
			PRI = TeamPlayerReplicationInfo(PC.PlayerReplicationInfo);
				
			if(PRI != None)
				PRI.DaredevilPoints += DaredevilPoints;	
		}
	}
}

simulated function ResetStunts()
{
	LastOnGroundLocation = Location;
	LastOnGroundTime = Level.TimeSeconds;
	InAirSpin = 0.0;
	InAirPitch = 0.0;
	InAirRoll = 0.0;
	OldRotation = Rotation;
	bOldVehicleOnGround = true;
}

simulated function SwitchToMode(EVehicleMode newMode, bool playStartupSound)
{
	if (bDriving)
	{
		bNoModeSwitch = true;
		bDriving = false;
		DrivingStatusChanged(); //this will purge all "old mode" related things
		VehicleMode = newMode;		
		bDriving = true;
		SetSounds(true);
		DrivingStatusChanged(); //this will create all "new mode" related things
		bNoModeSwitch = false;
	}
	else
		VehicleMode = newMode;	//when not being driven, DrivingStatusChanged already called
	
	InitMode();
	
	if (Role == ROLE_Authority)
		VehicleModeRep = VehicleMode; //send it to clients
	
	SVehicleUpdateParams();
	SetSounds(playStartupSound);
}

simulated function InitMode()
{
	if (VehicleMode == VM_Driving)
	{
		bCanStrafe=false;
		bCanFly=false;
		bFollowLookDir=false;
		bPCRelativeFPRotation=true;
	}
	else if (VehicleMode == VM_Flying)
	{
		bCanStrafe=true;
		bCanFly=true;
		bFollowLookDir=true;
		bPCRelativeFPRotation=false;
		bHeadingInitialized=false;
	}
}

simulated function SetSounds(bool playStartup)
{
	if (VehicleMode == VM_Driving)
	{
		IdleSound = DrivingIdleSound;
		StartUpSound = DrivingStartUpSound;
		ShutDownSound = DrivingShutDownSound;
		SoundVolume = DrivingSoundVolume;
		SoundRadius = DrivingSoundRadius;
	}
	else if (VehicleMode == VM_Flying)
	{
		IdleSound = FlyingIdleSound;
		StartUpSound = FlyingStartUpSound;
		ShutDownSound = FlyingShutDownSound;
		SoundVolume = FlyingSoundVolume;
		SoundRadius = FlyingSoundRadius;
	}
	
	if (AmbientSound != None)
		AmbientSound = IdleSound;
		
	if (playStartup)
		PlaySound(StartUpSound, SLOT_None, 1.0);
}

simulated function int NumPassengers()
{
	local int i, num;

	if (bDriving)
		num = 1;

	for (i = 0; i < WeaponPawns.length; i++)
		if (WeaponPawns[i] != None && WeaponPawns[i].bDriving)
			num++;

	return num;
}

simulated function UpdateVehicle( float DeltaTime )
{
	local KRigidBodyState RBState;
	local float VelSize;
	
	//bullshit override ._.
	if (Role == ROLE_Authority)
	{
		if (Controller != None && !bDriving)
			bDriving = true;
	}
	
	Super.UpdateVehicle(DeltaTime);
	
	//velocity limit check
	if (CurrentVelocityLimit != DesiredVelocityLimit)
	{
		if (CurrentVelocityLimit < DesiredVelocityLimit)
			CurrentVelocityLimit = DesiredVelocityLimit;
		else
		{
			VelSize = VSize(Velocity);
			
			if (DesiredVelocityLimit > VelSize)
				CurrentVelocityLimit = DesiredVelocityLimit;
			else
			{
				if (CurrentVelocityLimit - DeltaTime * VelocityLimitTransition > VelSize)
					CurrentVelocityLimit = FMax(DesiredVelocityLimit, VelSize);
				else
					CurrentVelocityLimit = FMax(DesiredVelocityLimit, CurrentVelocityLimit - DeltaTime * VelocityLimitTransition);
			}
		}
	}

	//we're only driving
	if (VehicleMode == VM_Driving)
		UpdateVehicleDrv(DeltaTime);
	else if (VehicleMode == VM_Flying)
		UpdateVehicleFly(DeltaTime);
		
	//pack state - ensure there is no desync
	if(Role == ROLE_Authority)
	{
		KGetRigidBodyState(RBState);
		
		PackKarmaState(RBState);
		PackState();
		UpdateNotifier++;
	}
}

simulated function UpdateVehicleDrv( float DeltaTime )
{
	local int i;
	local float maxSteerAngle, maxSteer, deltaSteer;
	local float EngineTorque, EngineBraking, EngineWheelRatio;
	local float NewTotalSpinVel, LSDSplit, EvenSplit, UseSplit;
	local float DriveTorque, GripTorque, TransInertia, BrakeTorque, LimitBrakeTorque, WheelTorque, GroundVelSize;
	local float VehicleForce, TransAcc;
	local float DampingScale, TurnDampingMag, TurnAngVel, PitchAngVel, RollAngVel, PitchDampingMag, RollDampingMag;
	local vector worldUp, worldRight, worldForward, KVel, AngVel, AirControlTorque, GroundVel, GroundVec, GravityAltitude;
	local KRigidBodyState rbState;
	local NitroVehicleWheel vw;
	local float BoostForce, SlopeModifier, GravityElevation, GravityTireloadModifier, GravityTireloadFix, WheelPenScale;
	local rotator GravityRot, AltX, AltY;
	local float TotalTireLoad, GroundTurnAng;
	local bool bTireOverloaded, bAllTiresOverloaded, bAllTiresOnGround;
	local KarmaParams KP;
				
	//velocity limit
	if (bNitro)
		DesiredVelocityLimit = NitroDrivingVelocityLimit;
	else
		DesiredVelocityLimit = DrivingVelocityLimit;
	
	//reset input if not driven
	if (!bDriving)
	{
		OutputBrake = 1.0;
		OutputGas = 0.0;
		OutputSteering = 0.0;
		ChangeGear(false);
	}	
		
	//reset
	NVVehicleForce = vect(0,0,0);
	NVVehicleTorque = vect(0,0,0);
	
	KGetRigidBodyState(rbState);
	KP = KarmaParams(KParams);
	
	//get karma params
	KVel =  KRBVecToVector(rbState.LinVel);
	
	worldForward = QuatRotateVector(rbState.Quaternion, vect(1,0,0));
	worldRight = QuatRotateVector(rbState.Quaternion, vect(0,1,0));
	worldUp = QuatRotateVector(rbState.Quaternion, vect(0,0,1));
	
	ForwardVel = KVel Dot worldForward;
	VehicleMPH = Abs( (ForwardVel * 3600.0) / 140800.0 ); // Convert from units per sec to miles per hour.
	
	GravityRot = Rotation - rotator(PhysicsVolume.Gravity);
	GravityRot.Pitch -= 16384;
	
	AltX.Pitch = GravityRot.Pitch;
	AltY.Pitch = GravityRot.Roll;
	AltY.Yaw = 16384;
	
	GravityAltitude = vector(AltX) + vector(AltY);
	GravityElevation = Atan(GravityAltitude.Z, Sqrt(GravityAltitude.X * GravityAltitude.X + GravityAltitude.Y * GravityAltitude.Y));
	GravityTireloadFix = 1.0 / Cos(FClamp(0.0, Abs(GravityElevation), pi/3 /* 60 degrees */));
	GravityTireloadModifier = Sin((float(GravityRot.Pitch) / 32768.0) * pi) * VehicleMass;
	
	/////////// STEERING ///////////
	maxSteerAngle = InterpCurveEval(MaxSteerAngleCurve,VSize(KVel));
	maxSteer = DeltaTime * SteerSpeed;
	
	// When using Jumping Vehicle mutator and holding down to jump, always steer straight.
	if(!bPushDown)
		deltaSteer = (-OutputSteering * maxSteerAngle) - ActualSteering; // Amount we want to move (target - current)
	else
		deltaSteer = -ActualSteering; 

	deltaSteer = FClamp(deltaSteer, -maxSteer, maxSteer);
	ActualSteering += deltaSteer;
	
	// Get body angular velocity
	AngVel = KRBVecToVector(rbState.AngVel);
	
	TurnAngVel = AngVel Dot worldUp;
	
	//Compute velocity on ground
	GroundVel = KVel - (worldUp * (KVel Dot worldUp));
	GroundVelSize = VSize(GroundVel);
	GroundVec = Normal(GroundVel);
	
	if (GroundVelSize > 0.01)
		GroundTurnAng = Acos(Abs((GroundVel Dot worldForward) / GroundVelSize)) / pi * 180.0;
	else
		GroundTurnAng = 0.0;
		
	/////////// ENGINE ///////////
	EngineTorque = OutputGas * InterpCurveEval(TorqueCurve, EngineRPM);
	
	//this is only used for wheels in air and on bugged tire load
	EngineBraking = (1.0 - OutputGas) * (EngineBrakeRPMScale*EngineRPM * EngineBrakeRPMScale*EngineRPM * EngineBrakeFactor);
			
	// Total gear ratio between engine and differential (ie before being split between wheels).
	// A higher gear ratio and the torque at the wheels is reduced.
	EngineWheelRatio = GearRatios[Gear] * TransRatio;
	
	// Reset engine RPM. We calculate this by adding the component of each wheel spinning.
	NewTotalSpinVel = 0.0;
	EngineRPM = 0.0;
	
	//quick scan overload status
	bAllTiresOverloaded = true;
	bAllTiresOnGround = true;
	
	for (i = 0; i < Wheels.Length; i++)	
	{	
		if (Wheels[i].TireLoad < WheelTireOverloadThreshold)
			bAllTiresOverloaded = false;
		
		if (!Wheels[i].bWheelOnGround)
			bAllTiresOnGround = false;
	}
		
	// Do model for each wheel.
	for (i = 0; i < Wheels.Length; i++)	
	{	
		vw = NitroVehicleWheel(Wheels[i]);
		
		bTireOverloaded = vw.TireLoad >= WheelTireOverloadThreshold;
					
		/////////// DRIVE ///////////
		if (!vw.bWheelOnGround)
			vw.PenScale = InterpCurveEval(WheelPenScaleCurve, 0.0) * UserBouncingMod;
		else if (bTireOverloaded) //keeping the pen scale high will result in bouncyness, so check it
		{
			if ( bAllTiresOverloaded || VSize(KVel) * 0.20 > GroundVelSize )
				vw.PenScale = LandingWheelPenScale; //falling down vertically and landed
			else if (KP != None && KP.bContactingLevel)
				vw.PenScale = InterpCurveEval(WheelPenScaleCurve, GroundVelSize) * UserBouncingMod;
			else 
			{
				//we're overloaded, but not critically, so add just half of the pen scale addition
				WheelPenScale = InterpCurveEval(WheelPenScaleCurve, 0.0);
				vw.PenScale = (WheelPenScale + ((InterpCurveEval(WheelPenScaleCurve, GroundVelSize) - WheelPenScale) / 2.0)) * UserBouncingMod;
			}
		}
		else
			vw.PenScale = InterpCurveEval(WheelPenScaleCurve, GroundVelSize) * UserBouncingMod;

		// Heuristic to divide torque up so that the wheels that are spinning slower get more of it.
		// Sum of LSDFactor across all wheels should be 1.
		// JTODO: Do we need to handle the case of vehicles with different size wheels?
		EvenSplit = 1/NumPoweredWheels;
		
		// If no wheels are spinning, just do an even split.
		if(TotalSpinVel > 0.1)
			LSDSplit = (TotalSpinVel - vw.SpinVel)/((NumPoweredWheels-1) * TotalSpinVel);
		else
			LSDSplit = EvenSplit;
			
		UseSplit = ((1-LSDFactor) * EvenSplit) + (LSDFactor * LSDSplit);
		
		// Calculate Drive Torque : applied at wheels (ie after gearbox and differential)
		// This is an 'open differential' ie. equal torque to each wheel
		if (bTireOverloaded || !vw.bWheelOnGround || OutputHandbrake)
			DriveTorque = UseSplit * ((EngineTorque - EngineBraking) / EngineWheelRatio);
		else
			DriveTorque = UseSplit * (EngineTorque / EngineWheelRatio);
		
		/////////// LONGITUDINAL ///////////

		// Calculate Grip Torque : longitudinal force against ground * distance of action (radius of tyre)
		// LongFrictionFunc is assumed to be reflected for negative Slip Ratio
		GripTorque = FTScale * vw.WheelRadius * vw.TireLoad * WheelLongFrictionScale * InterpCurveEval(vw.LongFrictionFunc, Abs(vw.SlipVel));
						
		if(vw.SlipVel < 0.0)
			GripTorque *= -1.0;
			
		// GripTorque can't be more than the torque needed to invert slip ratio.
		TransInertia = (EngineInertia / Abs(GearRatios[Gear] * TransRatio)) + vw.WheelInertia;
		
		// This section is does not handle friction (in UT2004 refered as automatic deceleration),
		// because the built-in wheel simulator acts improperly on braking (slides to side)
		BrakeTorque = 0.0;
		
		//If we are in air and have air control, then we don't brake on bandbrake
		if (bAllowAirControl && OutputHandbrake && !bVehicleOnGround)
			BrakeTorque = 0.0;
		else if(vw.SpinVel > 0.0)
			BrakeTorque = -OutputBrake * MaxBrakeTorque * FMin(1.0, UserBrakingMod);
		else
			BrakeTorque = OutputBrake * MaxBrakeTorque * FMin(1.0, UserBrakingMod);

		LimitBrakeTorque = ( Abs(vw.SpinVel) * TransInertia ) / DeltaTime; // Size of torque needed to completely stop wheel spinning.
		BrakeTorque = FClamp(BrakeTorque, -LimitBrakeTorque, LimitBrakeTorque); // Never apply more than this!

		// Resultant torque at wheel : torque applied from engine + brakes + equal-and-opposite from tire-road interaction.
		WheelTorque = DriveTorque + BrakeTorque - GripTorque;
	
		// Resultant linear force applied to car. (GripTorque applied at road)
		VehicleForce = GripTorque / (FTScale * vw.WheelRadius);

		// If the wheel torque is opposing the direction of spin (ie braking) we use friction to apply it.
		if( OutputBrake > 0.0 ||  (DriveTorque + BrakeTorque) * vw.SpinVel < 0.0)
		{
			vw.DriveForce = 0.0;
			vw.LongFriction = Abs(VehicleForce) + (OutputBrake * MinBrakeFriction);
		}
		else
		{
			vw.DriveForce = VehicleForce;
			vw.LongFriction = 0.0;
		}

		// Calculate torque applied back to chassis if wheel is on the ground and new wheel speed
		// The lower the gear ratio, the harder it is to accelerate the engine.
		if (vw.bWheelOnGround)
			vw.ChassisTorque = -1.0 * (DriveTorque + BrakeTorque) * ChassisTorqueScale;
		else
			vw.ChassisTorque = 0.0;

		TransAcc = WheelTorque / TransInertia;
		vw.SpinVel += TransAcc * DeltaTime;

		// Make sure the wheel can't spin in the wrong direction for the current gear.
		if(Gear == 0 && vw.SpinVel > 0.0)
			vw.SpinVel = 0.0;
		else if(Gear > 0 && vw.SpinVel < 0.0)
			vw.SpinVel = 0.0;

		// Accumulate wheel spin speeds to find engine RPM. 
		// The lower the gear ratio, the faster the engine spins for a given wheel speed.
		NewTotalSpinVel += vw.SpinVel;
		EngineRPM += vw.SpinVel / EngineWheelRatio;

		/////////// LATERAL ///////////

		//Parameter is in degrees, angle is between world forward and velocity projected to ground place
		if (bTireOverloaded)
			vw.LatFriction = WheelLatFrictionScale * vw.TireLoad * InterpCurveEval(vw.LatFrictionFunc, 0.0) * UserSteeringMod;
		else
			vw.LatFriction = WheelLatFrictionScale * vw.TireLoad * InterpCurveEval(vw.LatFrictionFunc, GroundTurnAng) * UserSteeringMod;
			
		vw.LatSlip = InterpCurveEval(vw.LatSlipFunc, vw.SlipAngle); 

		if(OutputHandbrake && vw.bHandbrakeWheel)
		{
			vw.LatFriction *= vw.HandbrakeFrictionFactor;
			vw.LatSlip *= vw.HandbrakeSlipFactor;
		}
				
		/////////// STEERING  ///////////

		// Pass on steering to wheels that want it.
		if(vw.SteerType == VST_Steered)
			vw.Steer = ActualSteering;
		else if(vw.SteerType == VST_Inverted)
			vw.Steer = -ActualSteering;
		else
			vw.Steer = 0.0;
			
		/////////// EFFECTS  ///////////
		vw.SlipVel = Abs(vw.SlipVel); //invalidated original meaning
				
		if ( OutputBrake == 0.0 && (Abs(vw.SlipAngle) < 3.0 || (Abs(Abs(vw.SlipAngle) - 90) < 3.0 && ForwardVel < 0)))
			vw.SlipVel = FMin(vw.SlipVel, DustSlipThresh * 0.5);
			
		if(OutputHandbrake && VSize(KVel) > StopThreshold)
			vw.SlipVel = DustSlipThresh * 1.50;
	}
	
	/////////// POST DIFFERENTIAL  ///////////	
	for (i = 0; i < JoinedWheels.Length; i++)
		class'NVDifferential'.static.ApplyDifferential(JoinedWheels[i]);
	
	/////////// FRICTION  ///////////
			
	//This acts as automatic deceleration, and is hacked by applying the force directly,
	//without having wheels to know anything about it
	if (Abs(GroundVelSize) > StopThreshold && OutputGas == 0.0 && OutputBrake == 0.0 && !OutputHandbrake)
	{
		TotalTireLoad = 0.0;
		
		for (i = 0; i < Wheels.Length; i++)
		{
			//if tire is overloaded, we used the other method
			if (Wheels[i].bWheelOnGround && (!bTireOverloaded || EngineBraking == 0.0))
				TotalTireLoad += FMax(FMin(Wheels[i].TireLoad, WheelTireOverloadThreshold) * GravityTireloadFix + GravityTireloadModifier, 0.0);
		}
		
		NVVehicleForce -= GroundVec * InterpCurveEval(FrictionCurve, Abs(TurnAngVel)) * TotalTireLoad * UserBrakingMod;
	}
			
	/////////// NITRO  ///////////
	
	//set torque curve for engine 
	if (bNitro)
		TorqueCurve = NitroTorqueCurve;
	else
		TorqueCurve = NormalTorqueCurve;
	
	//if we're on ground, prevent climbing
	//compute based on gravity	
	if (GravityRot.Pitch > 0)
		SlopeModifier = InterpCurveEval(SlopeForceModifier, GravityRot.Pitch);
	else
		SlopeModifier = InterpCurveEval(SlopeForceModifier, 0);
	
	if (bVehicleOnGround && GravityRot.Pitch > 0)
	{			
		for(i = 0; i < TorqueCurve.Points.Length; i++)
			TorqueCurve.Points[i].OutVal *= SlopeModifier;
	}
		
	//nitro boost
	if(bVehicleOnGround && bNitro)
	{	
		//use the VehicleMPH do determine if there is a low speed bonus
		//if going backwards, use 0
		
		if (Gear == 0)
			BoostForce = InterpCurveEval(BoostForceMagnitude, 0);
		else
			BoostForce = InterpCurveEval(BoostForceMagnitude, VehicleMPH);

		//not below zero
		BoostForce = FMax(BoostForce, 0);
		SlopeModifier = FMax(SlopeModifier, 0);
			
		NVVehicleForce += worldForward * BoostForce * SlopeModifier;
	}
		
	// EngineRPM is in radians per second, want in revolutions per minute
	EngineRPM /= NumPoweredWheels;
	EngineRPM /= 2.0 * Pi; // revs per sec
	EngineRPM *= 60;
	EngineRPM = FMax( EngineRPM, 0.01 ); // ensure always positive!

	// Update total wheel spin vel
	TotalSpinVel = NewTotalSpinVel;
	
	// Turn (yaw) damping.
	DampingScale = 1.0 - MinAirControlDamping;

	if(bAllowAirControl && !bNitro && !bVehicleOnGround)
	{
		TurnDampingMag = (1.0 - DampingScale*Abs(OutputSteering)) * TurnDamping * TurnAngVel;
		NVVehicleTorque += -TurnDampingMag * worldUp;
	}
	else
	{
		//check restitution
		if (bVehicleOnGround)
		{
			if (OutputSteering * TurnAngVel * ForwardVel >= 0.0)
				TurnDampingMag = InterpCurveEval(TurnDampingRestitution, GroundTurnAng * Abs(OutputSteering));
			else
				TurnDampingMag = 1.0 - Abs(OutputSteering);
		}
		else
			TurnDampingMag = 1.0;
		
		TurnDampingMag *= TurnDamping * TurnAngVel * UserSteeringMod;
		NVVehicleTorque += -TurnDampingMag * worldUp;
	}

	// If vehicle is in the air and we are allowing air control...
	if(bDriving && !bVehicleOnGround)
	{
		PitchAngVel = AngVel Dot worldRight;
		RollAngVel = AngVel Dot worldForward;
			
		if(bAllowAirControl && !bNitro && !bPushDown)
		{	
			AirControlTorque = (worldRight * OutputPitch * -AirPitchTorque);

			if(bIsWalking)
				AirControlTorque += (worldForward * OutputSteering * -AirRollTorque);
			else
				AirControlTorque += (worldUp * OutputSteering * -AirTurnTorque);

			NVVehicleTorque += AirControlTorque;

			// Damping forces
			PitchDampingMag = (1.0 - DampingScale*Abs(OutputPitch)) * AirPitchDamping * PitchAngVel;
			RollDampingMag = (1.0 - DampingScale*Abs(OutputSteering)) * AirRollDamping * RollAngVel;

			NVVehicleTorque += (-PitchDampingMag * worldRight) + (-RollDampingMag * worldForward);
		}
		else
		{
			PitchDampingMag = AirPitchDamping * PitchAngVel;
			RollDampingMag = AirRollDamping * RollAngVel;
			NVVehicleTorque += (-PitchDampingMag * worldRight) + (-RollDampingMag * worldForward);
		}
	}
}

simulated function UpdateVehicleFly(float DeltaTime)
{
	local vector DirX, DirY, DirZ;
	local vector Forward, Right, Up, AngVel, KVel;
	local float TurnAngVel, RollAngVel, PitchAngVel, ForwardVelMag, RightVelMag, UpVelMag;
	local float CurrentHeading, DesiredHeading;
	local float DeltaTargetHeading, MaxDeltaHeading, DeltaHeading, TurnTorqueMag, RollTorqueMag, PitchTorqueMag;
	local vector LookDir, PlaneLookDir;
	local rotator LookRot;
	local float EngineBraking, NewTotalSpinVel;
	local NitroVehicleWheel vw;
	local KRigidBodyState RBState;
	local int i;
	
	VehicleMPH = 0.0;

	//velocity limit
	if (bNitro)
		DesiredVelocityLimit = NitroFlyingVelocityLimit;
	else
		DesiredVelocityLimit = FlyingVelocityLimit;

	//reset
	NVVehicleForce = vect(0,0,0);
	NVVehicleTorque = vect(0,0,0);

	// Dont go adding forces if vehicle is asleep.
	if( !KIsAwake() )
		return;
	
	KGetRigidBodyState(rbState);
	
	//get karma params
	KVel =  KRBVecToVector(rbState.LinVel);
		
	// Zero force/torque accumulation.
	Up = vect(0, 0, 1);

	if( bDriving)
	{
		// Calc up (z), right(y) and forward (x) vectors	
		DirX = QuatRotateVector(rbState.Quaternion, vect(1,0,0));
		DirY = QuatRotateVector(rbState.Quaternion, vect(0,1,0));
		DirZ = QuatRotateVector(rbState.Quaternion, vect(0,0,1));

		// 'World plane' forward & right vectors ie. no z component.
		Forward = DirX;
		Forward.Z = 0.0;
		Forward = Normal(Forward);

		Right = DirY;
		Right.Z = 0.0;
		Right = Normal(Right);
		
		// Get body angular velocity
		AngVel = KRBVecToVector(RBState.AngVel);
		TurnAngVel = AngVel Dot Up;
		RollAngVel = AngVel Dot DirX;
		PitchAngVel = AngVel Dot DirY;

		ForwardVelMag = KVel Dot Forward;
		RightVelMag = KVel Dot Right;
		UpVelMag = KVel Dot Up;

		// Apply speed limit
		
		// Thrust
		if (bNitro)
			NVVehicleForce += (OutputThrust * MaxNitroThrustForce * Forward);
		else		
			NVVehicleForce += (OutputThrust * MaxThrustForce * Forward);
			
		NVVehicleForce -= ( (1.0 - Abs(OutputThrust)) * LongDamping * ForwardVelMag * Forward);

		// Strafe
		NVVehicleForce += (-OutputStrafe * MaxStrafeForce * Right);
		NVVehicleForce -= ( (1.0 - Abs(OutputStrafe)) * LatDamping * RightVelMag * Right);

		// Rise
		AccumulatedTime += DeltaTime;
		if (AccumulatedTime > RandForceInterval)
		{
			AccumulatedTime = 0.0;
			RandForce.X = 2 * (FRand() - 0.5) * MaxRandForce;
			RandForce.Y = 2 * (FRand() - 0.5) * MaxRandForce;
			RandForce.Z = 2 * (FRand() - 0.5) * MaxRandForce;
			RandTorque.X = (FRand() - 0.5) * MaxRandForce;
			RandTorque.Y = (FRand() - 0.5) * MaxRandForce;
			RandTorque.Z = (FRand() - 0.5) * MaxRandForce;
		}

		//if above the limit then force going down
		if (Location.Z > Level.StallZ)
			OutputRise = -3.0;

		if (OutputRise == 0) // If not pushing up or down, apply vertical damping and small perturbation force.
		{
			NVVehicleForce -= (UpDamping * UpVelMag * Up);
			NVVehicleForce += RandForce;
			NVVehicleTorque += RandTorque;
		}
		else
			NVVehicleForce += (OutputRise * MaxRiseForce * Up);
			
		//DebugInfo = FString::Printf(TEXT("HoverHeight Set To %f"), HoverHeight);

		LookRot.Pitch = DriverViewPitch;
		LookRot.Yaw = DriverViewYaw;
		LookRot.Roll = 0.0;
		LookDir = vector(LookRot);

		//GTempLineBatcher->AddLine(Location, Location + 100 * LookDir, FColor(255, 0, 0));

		// We try to turn the helicopter to match the way the camera is facing.

		//// YAW ////

		// Project Look dir into z-plane
		PlaneLookDir = LookDir;
		PlaneLookDir.Z = 0.0;
		PlaneLookDir = Normal(PlaneLookDir);

		CurrentHeading = HeadingAngle(Forward);
		DesiredHeading = HeadingAngle(PlaneLookDir);

		if (!bHeadingInitialized)
		{
			TargetHeading = CurrentHeading;
			OldDeltaHeading = 0.0;
			bHeadingInitialized = true;
		}		

		// Move 'target heading' towards 'desired heading' as fast as MaxYawRate allows.
		DeltaTargetHeading = FindDeltaAngle(TargetHeading, DesiredHeading);
		MaxDeltaHeading = DeltaTime * MaxYawRate;
		DeltaTargetHeading = FClamp(DeltaTargetHeading, -MaxDeltaHeading, MaxDeltaHeading);
		TargetHeading = UnwindHeading(TargetHeading + DeltaTargetHeading);
		
		// Then put a 'spring' on the copter to target heading.
		DeltaHeading = FindDeltaAngle(CurrentHeading, TargetHeading);
		TurnTorqueMag = (DeltaHeading / pi) * TurnTorquePFactor + ((DeltaHeading - OldDeltaHeading)/pi) * TurnTorqueDFactor;
		TurnTorqueMag = FClamp( TurnTorqueMag, -TurnTorqueMax, TurnTorqueMax );
		NVVehicleTorque += ( TurnTorqueMag * Up );
		OldDeltaHeading = DeltaHeading;

		//GStatGraph->AddDataPoint(FString(TEXT("TurnTorqueMag")), TurnTorqueMag, true);

		//// ROLL ////

		// Add roll torque about local X vector as helicopter turns.

		RollTorqueMag = ( (-DeltaHeading / pi) * RollTorqueTurnFactor ) + ( OutputStrafe * RollTorqueStrafeFactor );
		RollTorqueMag = FClamp( RollTorqueMag, -RollTorqueMax, RollTorqueMax );
		NVVehicleTorque += ( RollTorqueMag * DirX );

		//// PITCH ////
		PitchTorqueMag = ( OutputThrust * PitchTorqueFactor );
		PitchTorqueMag = FClamp( PitchTorqueMag, -PitchTorqueMax, PitchTorqueMax );
		NVVehicleTorque += ( PitchTorqueMag * DirY );

		// Steer (yaw) damping
		NVVehicleTorque -= ( TurnAngVel * TurnDamping * Up );

		// Roll damping
		NVVehicleTorque -= ( RollAngVel * RollDamping * DirX );

		// Pitch damping
		NVVehicleTorque -= ( PitchAngVel * PitchDamping * DirY );

		/////// OUTPUT ////////

		// Set current speed. Convert from units per sec to miles per hour.
		VehicleMPH = (Abs(ForwardVelMag) * 3600.0f) / 140800.0f;
		ForwardVel = ForwardVelMag;
	}
	else
		NVVehicleForce -= (MaxRiseForce * Up); // Go down if no-one driving.

	//update wheels if we have them
	if (Wheels.Length == 0)
		return;

	//check whether the wheels are spinning, if they are then slow them down
	EngineBraking = (EngineBrakeRPMScale*EngineRPM * EngineBrakeRPMScale*EngineRPM * EngineBrakeFactor);

	// Reset engine RPM. We calculate this by adding the component of each wheel spinning.
	NewTotalSpinVel = 0.0;
	EngineRPM = 0.0;

	for (i = 0; i < Wheels.Length; i++)	
	{	
		vw = NitroVehicleWheel(Wheels[i]);
		vw.SpinVel = 0.0;
		
		/*TransInertia = (EngineInertia / (GearRatios[1] * TransRatio)) + vw.WheelInertia;
		
		if (vw.SpinVel != 0.0)
		{
			GripTorque = FTScale * vw.WheelRadius * vw.TireLoad * WheelLongFrictionScale;
			
			if (vw.SpinVel < 0.0)
			{
				if (Abs(GripTorque) > 0.0)
					vw.SpinVel += vw.SpinVel + (GripTorque / TransInertia) * DeltaTime;
				else
					vw.SpinVel = FMin(vw.SpinVel + (EngineBraking / TransInertia) * DeltaTime, 0.0);
			}
			else
			{
				if (Abs(GripTorque) > 0.0)
					vw.SpinVel -= vw.SpinVel - (GripTorque / TransInertia) * DeltaTime;	
				else
					vw.SpinVel = FMax(vw.SpinVel - (EngineBraking / TransInertia) * DeltaTime, 0.0);	
			}
		}*/
		
		NewTotalSpinVel += vw.SpinVel;
		EngineRPM += Abs(vw.SpinVel) / (GearRatios[4] * TransRatio); //use gear 4 for rpm
		
		if(VSize(KVel) > StopThreshold && vw.bWheelOnGround)
			vw.SlipVel = DustSlipThresh * 1.50;
	}
	
	EngineRPM /= NumPoweredWheels;
	EngineRPM /= 2.0 * Pi; // revs per sec
	EngineRPM *= 60;
	EngineRPM = FMax( EngineRPM, 0.01 ); // ensure always positive!

	// Update total wheel spin vel
	TotalSpinVel = NewTotalSpinVel;

}

simulated static function float HeadingAngle(vector dir)
{
	local float angle;
	
	angle = acos( FClamp(dir.X,-1.0,1.0) );

	if(dir.Y < 0.0)
		angle *= -1.0;

	return angle;
}

simulated static function float FindDeltaAngle(float a1, float a2)
{
	local float delta;
	
	delta = a2 - a1;

	if(delta > pi)
		delta = delta - (pi * 2.0);
	else if(delta < -pi)
		delta = delta + (pi * 2.0);

	return delta;
}

simulated static function float UnwindHeading(float a)
{
	while(a > pi)
		a -= pi * 2.0;

	while(a < -pi)
		a += pi * 2.0;

	return a;
}

simulated static function FloatToWordFP100(float f, out byte b1, out byte b2)
{
	local int i;
	local bool b;
	
	i = Round(FClamp(-32768.0, f*100, 32767.0));
	b = i < 0;
	i = Abs(i);
	
	b1 = byte(i & 0xFF);
	b2 = byte((i >> 8) & 0xFF);
	
	if (b)
		b2 = b2 | 0x80;
}

simulated static function WordFP100ToFloat(byte b1, byte b2, out float f)
{
	f = b1 + ((b2 & 0x7F) << 8);
	
	if ((b2 & 0x80) != 0)
		f *= -1;
	
	f /= 100.0f;
}

simulated static function byte FloatToRangeByte(float f)
{	
	return byte(Round(FClamp(0.0, (f + 1.0), 2.0) * 127)); //ensure 0 gets transmitted well	
}

simulated static function float RangeByteToFloat(byte b)
{
	return (float(b) / 127.0) - (1.0);
}

simulated static function byte FloatToHalfRangeByte(float f)
{
	return byte(Round(FClamp(0.0, f, 1.0) * 255));
}

simulated static function float HalfRangeByteToFloat(byte b)
{
	return float(b) / 255.0;
}

simulated event SetInitialState()
{
	Super(Pawn).SetInitialState();
}

simulated function Tick(float DeltaTime)
{
	local vector KVel;
	local KRigidBodyState RBState;
				
	if (!bVehicleInactive)
		TickActive(DeltaTime);	
	
	if (Role == ROLE_Authority)
	{
		if(bShielded && Level.TimeSeconds > ShieldExpirationTime)
		{
			bShielded = false;
			bRcvrShielded = false;
		}
			
		if(bZapped && Level.TimeSeconds > ZapExpirationTime)
		{
			bZapped = false;
			ServerRcvrShield();
		}
	}
	
	//shield shader
	if (!bWasShielded && bShielded)
	{
		if (bRcvrShielded)
			MakeRcvrShieldEffects();
		else
			MakeShieldEffects();
	}
	else if (bWasShielded && !bShielded)
		RemoveShieldEffects();
	
	bWasShielded = bShielded;	
	
	//zap shader
	if (!bWasZapped && bZapped)
		MakeEMPEffects();
	else if (bWasZapped && !bZapped && !bShielded)
		RemoveEMPEffects();
	
	bWasZapped = bZapped;	
		
	//wake karma if we have any passenger and the vehicle isn't driven to force update state
	if (!bDriving && NumPassengers() != 0)
		KWake();

	//ensure the karma is awaken if we have some velocity
	KGetRigidBodyState(RBState);
	KVel =  KRBVecToVector(RBState.LinVel);
			
	if (VSize(KVel) > StopThreshold)
		KWake();
}

simulated function TickActive(float DeltaTime)
{	
	local int i;
	local Coords WheelCoords;
	local Material UnderWheel;
	local vector HitLoc, HitRot, TraceStart, TraceEnd, DropExtent;
			
	Super(Vehicle).Tick(deltaTime);
	
	if (FlipTimeLeft > 0)
	{
		KWake();
		FlipTimeLeft -= deltaTime;
		if (FlipTimeLeft <= 0 && !bDriving)
			bVehicleInactive = true;
	}
		
	if (bDriving)
	{	
		// If on the server - we work out input from the client
		if(Role == ROLE_Authority)
			ProcessInput();
		
		//keybinds
		LoadUserSettings();
				
		//nitro
		TickNitro(DeltaTime);	
		
		//wheels
		if (Level.NetMode != NM_DedicatedServer)
		{
			// Update dust kicked up by wheels.
	 		for(i=0; i<Dust.Length; i++)
	   		Dust[i].UpdateDust(Wheels[i], DustSlipRate, DustSlipThresh);
	   		
			for (i = 0; i < SkidEffect.Length; i++)
			{
				WheelCoords = GetBoneCoords(Wheels[i].BoneName);
				TraceStart = WheelCoords.Origin;
				DropExtent = Vect(0,0,0);
				DropExtent.Z = Wheels[i].WheelRadius * 3;
				TraceEnd = TraceStart - DropExtent;
				Trace(HitLoc, HitRot, TraceEnd, TraceStart,,, UnderWheel);
				
				if (NVClient == None)
					SkidEffect[i].Update(self, i, UnderWheel, DustSlipThresh, true);
				else
					SkidEffect[i].Update(self, i, UnderWheel, DustSlipThresh, NVClient.MyInteraction.MySettings.bCheckSkidding);
			}
		}
				
		if (VehicleMode == VM_Driving)
			TickDrv(DeltaTime);
		else if (VehicleMode == VM_Flying)
			TickFly(DeltaTime);
						
	}
}

simulated function TickDrv(float DeltaTime)
{
  local int i;
  local vector worldUp, worldRight, worldForward;
  local vector oldWorldUp, oldWorldRight, oldWorldForward;
  local float EnginePitch, SteerBoneAngle;
  local float DeltaHeading, DeltaPitch, DeltaRoll;
  local rotator SteerRot;
	local bool bOldPushDown,bCurrentOnGround;
	local vector KVel, Loc2D;
	local vector ForwardsInOldPlane;
	local float FDareDevilPoints;
	local KRigidBodyState RBState;
	
	local KarmaParams KP;
	local PlayerController PC;

	//Wake
  KWake();

	KGetRigidBodyState(RBState);
	
	//get karma params	
	KVel =  KRBVecToVector(RBState.LinVel);

	// Update ForwardVel, VehicleMPH and bIsInverted on both server and client.
	worldForward = QuatRotateVector(rbState.Quaternion, vect(1,0,0));
	worldRight = QuatRotateVector(rbState.Quaternion, vect(0,1,0));
	worldUp = QuatRotateVector(rbState.Quaternion, vect(0,0,1));
	bIsInverted = worldUp.Z < 0.2;
		
	if(Mesh.IsA('SkeletalMesh') && SteerBoneName != '')
	{
		SteerBoneAngle = (ActualSteering/InterpCurveEval(MaxSteerAngleCurve,VSize(KVel))) * SteerBoneMaxAngle * (65535.0/360.0);

		SteerRot = rot(0,0,0);

		if(SteerBoneAxis == AXIS_X)
			SteerRot.Roll = SteerBoneAngle;
		else if(SteerBoneAxis == AXIS_Y)
			SteerRot.Pitch = SteerBoneAngle;
		else
			SteerRot.Yaw = SteerBoneAngle;

		SetBoneDirection(SteerBoneName, SteerRot, vect(0, 0, 0), 1, 0);	
	}

	// Update any stunt variables.
	KP = KarmaParams(KParams);
	PC = PlayerController(Controller);
	
	if(bDoStuntInfo && KP != None && PC != None)
	{
		GetAxes(OldRotation,oldWorldForward,oldWorldRight,oldWorldUp);
		
		ForwardsInOldPlane = worldForward - (worldForward Dot oldWorldUp) * oldWorldUp;
		ForwardsInOldPlane = Normal(ForwardsInOldPlane);

		DeltaHeading = acos( FClamp( ForwardsInOldPlane Dot oldWorldForward, -1.0, 1.0 ) );
		 
		if( (ForwardsInOldPlane Dot oldWorldRight) < 0.0 )
			DeltaHeading *= -1.0;

		DeltaPitch = asin( FClamp(worldForward Dot oldWorldUp, -1.0, 1.0) );
		DeltaRoll = asin( FClamp(worldRight Dot oldWorldUp, -1.0, 1.0) );

		bCurrentOnGround = (bVehicleOnGround || KP.bContactingLevel);
		DaredevilPoints = 0;
		FDaredevilPoints = 0.0;

		if(bCurrentOnGround)
		{
			if(!bOldVehicleOnGround && LastOnGroundTime > 0)
			{
				// We just landed - see if we should display Daredevil 'message'
				InAirTime = Level.TimeSeconds - LastOnGroundTime;
				Loc2D = (Location - LastOnGroundLocation);
				Loc2D.Z = 0;
				InAirDistance = VSize(Loc2D)*0.01875; // Convert to meters

				FDaredevilPoints += FMax((Abs(InAirSpin)/(0.5*DaredevilThreshInAirSpin)) - 1.0, 0.0);
				FDaredevilPoints += FMax((Abs(InAirPitch)/(0.5*DaredevilThreshInAirPitch)) - 1.0, 0.0);
				FDaredevilPoints += FMax((Abs(InAirRoll)/(0.5*DaredevilThreshInAirRoll)) - 1.0, 0.0);
				FDaredevilPoints += FMax((InAirTime/(0.5*DaredevilThreshInAirTime)) - 1.0, 0.0);
				FDaredevilPoints += FMax((InAirDistance/(0.5*DaredevilThreshInAirDistance)) - 1.0, 0.0);

				DaredevilPoints = 10.0 * (FDaredevilPoints - 1.0); //min level 10

				// A wheel must be touching the ground on landing to get a daredevil
				if( bVehicleOnGround && DaredevilPoints > 0 )
					OnDaredevil();
			}

			LastOnGroundLocation = Location;
			LastOnGroundTime = Level.TimeSeconds;
			InAirSpin = 0.0;
			InAirPitch = 0.0;
			InAirRoll = 0.0;
		}
		else
		{
			InAirSpin += (180.0/PI) * DeltaHeading;
			InAirPitch += (180.0/PI) * DeltaPitch;
			InAirRoll += (180.0/PI) * DeltaRoll;
		}

		OldRotation = Rotation;
		bOldVehicleOnGround = bCurrentOnGround;
	}

	if(bAllowChargingJump)
	{
		bOldPushDown = bPushDown;

		if (bVehicleOnGround)
			bPushDown = (OutputPitch < 0);

		if(bPushDown)
		{
			// PRESSING CRUNCH

			// Accumulate jump/spin forces.
			JumpForce = Clamp(JumpForce + MaxJumpForce * (DeltaTime/JumpChargeTime), 0, MaxJumpForce);

			if( Abs(OutputSteering) > 0.01 )
				JumpSpin = Clamp(JumpSpin + MaxJumpSpin * (DeltaTime/JumpChargeTime) * -OutputSteering, -MaxJumpSpin, MaxJumpSpin);
			else
				JumpSpin = 0.0;
		}
		else if(bOldPushDown)
		{
			// JUST STOPPED PRESSING CRUNCH
			Jumping();	//give script a chance to alter JumpForce or do effects

			// Do the jump.
			if (Role == ROLE_Authority)
				ServerChargingJump(worldForward, worldRight, worldUp); 

			JumpForce = 0;
			JumpSpin = 0;
		}
	}
	
	// Additional input parsing - happens when there is a client (i.e not dedicated server - it will be sent via netcode)
	if (Level.NetMode != NM_DedicatedServer)
	{
		if (Throttle > 0.0 && LastThrottle <= 0.0)
		{
			if (Level.TimeSeconds - LastThrottleTurnOnTime < 0.2)
				FastJump();
				
			LastThrottleTurnOnTime = Level.TimeSeconds;
		}
		
		LastThrottle = Throttle;
	}

 	// Dont bother doing effects on dedicated server.
	
	if(Level.NetMode != NM_DedicatedServer)
	{
		// Update engine sound pitch
		EnginePitch = 255.0 * ((EngineRPM+IdleRPM)/EngineRPMSoundRange);
		EnginePitch = FClamp(EnginePitch, 0.0, 255.0);
		SoundPitch = byte(EnginePitch);
		
		if (!bDropDetail)
		{
			if(bMakeBrakeLights)
			{
				for(i = 0; i < 2; i++)
	        if (BrakeLight[i] != None)
						BrakeLight[i].bCorona = True;
	
				for(i = 0; i < 2; i++)
				{
					if (BrakeLight[i] != None)
					{
						if (bZapped)
							BrakeLight[i].UpdateBrakelightState(0, 1); 
						else if (!bVehicleOnGround && OutputHandbrake && bAllowAirControl)
							BrakeLight[i].UpdateBrakelightState(0, Gear); 
						else
							BrakeLight[i].UpdateBrakelightState(OutputBrake, Gear);
					}
				}
			}
		}
	}
}

simulated function TickFly(float DeltaTime)
{
	local float EnginePitch, DesiredOpacity, DeltaOpacity, MaxOpacityChange, ThrustAmount;
	local bool NewFlyStreamerActive, bIsBehindView;
	local vector RelVel;
	local TrailEmitter T;
	local PlayerController PC;
	local int i;
	
	//Wake
  KWake();
	
	if(Level.NetMode != NM_DedicatedServer)
	{
    EnginePitch = 64.0 + VSize(Velocity)/MaxPitchSpeed * 32.0;
    SoundPitch = FClamp(EnginePitch, 64, 96);
      
		if (FlyStreamerEffect.Length > 0)
		{
			PC = Level.GetLocalPlayerController();
			
			if (PC != None && PC.ViewTarget == self)
				bIsBehindView = PC.bBehindView;
			else
				bIsBehindView = true;
						
			if(!bIsBehindView)
				FlyStreamerCurrentOpacity = 0.0;
			else
			{
				RelVel = Velocity << Rotation;
					
				// Update streamer opacity (limit max change speed)
				DesiredOpacity = (RelVel.X - FlyStreamerOpacityRamp.Min)/(FlyStreamerOpacityRamp.Max - FlyStreamerOpacityRamp.Min);
				DesiredOpacity = FClamp(DesiredOpacity, 0.0, FlyStreamerOpacityMax);
				
				MaxOpacityChange = DeltaTime * FlyStreamerOpacityChangeRate;
				
				DeltaOpacity = DesiredOpacity - FlyStreamerCurrentOpacity;
				DeltaOpacity = FClamp(DeltaOpacity, -MaxOpacityChange, MaxOpacityChange);
			
				FlyStreamerCurrentOpacity += DeltaOpacity;
			}
			
			if (!bIsBehindView)
			{
				for(i = 0; i < FlyThrusterEffect.Length; i++)
					FlyThrusterEffect[i].SetThrustEnabled(false);
			}
			else
			{
				ThrustAmount = FClamp(OutputThrust, 0.0, 1.0);
			
				for(i = 0; i < FlyThrusterEffect.Length; i++)
				{
					FlyThrusterEffect[i].SetThrustEnabled(true);
					
					if (FlyThrusterEffectDynamicThrust[i] == 1)
						FlyThrusterEffect[i].SetThrust(ThrustAmount);
					else
						FlyThrusterEffect[i].SetThrust(0.0);
				}
			}
			
			if(FlyStreamerCurrentOpacity < 0.01)
				NewFlyStreamerActive = false;
			else
				NewFlyStreamerActive = true;
					
			for(i = 0; i<FlyStreamerEffect.Length; i++)
			{
				if(NewFlyStreamerActive)
				{
					if(!FlyStreamerActive)
					{
						T = TrailEmitter(FlyStreamerEffect[i].Emitters[0]);
						T.ResetTrail();
					}
	
					FlyStreamerEffect[i].Emitters[0].Disabled = false;
					FlyStreamerEffect[i].Emitters[0].Opacity = FlyStreamerCurrentOpacity;
				}
				else
				{
					FlyStreamerEffect[i].Emitters[0].Disabled = true;
					FlyStreamerEffect[i].Emitters[0].Opacity = 0.0;
				}
			}	
			
			FlyStreamerActive = NewFlyStreamerActive;
		}
	}
}

function DischargeNitro(float DeltaTime)
{
	NitroCharge -= DeltaTime * NitroDischargeRate;
}

function ChargeNitro(float DeltaTime, float RealVelocity)
{
	if (!bZapped && NitroCharge < 100 && RealVelocity >= NitroMinVelToCharge)
		NitroCharge += DeltaTime * NitroChargeRate;
}

function DischargeShield(float DeltaTime)
{
	ShieldCharge -= DeltaTime * (100.0 / ShieldDuration);
}

function ChargeShield(float DeltaTime, float RealVelocity)
{
	if (!bZapped && ShieldCharge < 100 && RealVelocity >= ShieldMinVelToCharge && (Level.NetMode == NM_Standalone || NumPassengers() >= MinimunShieldPassengers))
		ShieldCharge += DeltaTime * ShieldChargeRate;
}

simulated function ClientDischargeNitro(float DeltaTime)
{
	NitroCharge -= DeltaTime * NitroDischargeRate;
}

simulated function ClientChargeNitro(float DeltaTime, float RealVelocity)
{
	if (!bZapped && NitroCharge < 100 && RealVelocity >= NitroMinVelToCharge)
		NitroCharge += DeltaTime * NitroChargeRate;
}

simulated function ClientDischargeShield(float DeltaTime)
{
	ShieldCharge -= DeltaTime * (100.0 / ShieldDuration);
}

simulated function ClientChargeShield(float DeltaTime, float RealVelocity)
{
	if (!bZapped && ShieldCharge < 100 && RealVelocity >= ShieldMinVelToCharge && (Level.NetMode == NM_Standalone || NumPassengers() >= MinimunShieldPassengers))
		ShieldCharge += DeltaTime * ShieldChargeRate;
}

simulated function TickNitro(float DeltaTime)
{
	local int i;
	local int DesiredOpacity;
	local bool bIsBehindView;
	local bool bEmptyCheck;
	local PlayerController PC;
	local float RealVelocity;
	
	if (Role == ROLE_Authority)
	{
		RealVelocity = VSize(Velocity);
			
		if (ForwardVel < 0)
			RealVelocity *= -1;
		
		if (bNitro)
		{	
			DischargeNitro(DeltaTime);
											
			if (NitroCharge <= 0) 
			{
				NitroOff();
				NitroCharge = FMax(NitroCharge, 0);
			}			
		}
		else
		{							
			ChargeNitro(DeltaTime, RealVelocity);
			NitroCharge = FMin(NitroCharge, 100);
		}
		
		if (bToggleableShield)
		{
			if (bShielded && !bRcvrShielded)
			{
				DischargeShield(DeltaTime);
				
				if (ShieldCharge <= 0) 
				{
					bShielded = false;
					ShieldCharge = FMax(ShieldCharge, 0);
				}	
			}
			else
			{
				ChargeShield(DeltaTime, RealVelocity);
				ShieldCharge = FMin(ShieldCharge, 100);
			}
		}			
	}
	else
	{
		// Client nitro status simulation (Nitro is only authorative on server)
		RealVelocity = VSize(Velocity);
			
		if (ForwardVel < 0)
			RealVelocity *= -1;
		
		if (bNitro)
		{
			ClientDischargeNitro(DeltaTime);
			NitroCharge = FMax(NitroCharge, 0);
		}
		else
		{		
			ClientChargeNitro(DeltaTime, RealVelocity);
			NitroCharge = FMin(NitroCharge, 100);
		}
		
		if (bToggleableShield)
		{
			if (bShielded && !bRcvrShielded)
			{
				ClientDischargeShield(DeltaTime);
				ShieldCharge = FMax(ShieldCharge, 0);
			}
			else
			{
				ClientChargeShield(DeltaTime, RealVelocity);
				ShieldCharge = FMin(ShieldCharge, 100);
			}
		}
	}
						
	//effects - only on clients and listened servers
	//update the client state variables here
	if(Level.NetMode != NM_DedicatedServer)
	{	
		if (bWasNitro && !bNitro)
			DestroyNitroEffects();
		else if (!bWasNitro && bNitro)
			CreateNitroEffects();

		bWasNitro = bNitro;
					
		if (NitroTrailEffect.Length > 0)
		{
			PC = Level.GetLocalPlayerController();
			if (PC != None && PC.ViewTarget == self)
				bIsBehindView = PC.bBehindView;
			else
				bIsBehindView = true;
					
			// Update streamer opacity (limit max change speed)
			if (bNitro)
			{
				if (!bIsBehindView)
					DesiredOpacity = 0;
				else
					DesiredOpacity = 1;
			}
			else
				DesiredOpacity = -1;
					
			if (DesiredOpacity != OldNitroTrailOpacity)
			{
				for(i=0; i<NitroTrailEffect.Length; i++)
				{
					if (NitroTrailEffect[i] != None)
					{								
						switch(DesiredOpacity)
						{				
							case 1:
								NitroTrailEffect[i].Emitters[0].Disabled = false;
								NitroTrailEffect[i].Emitters[0].Opacity = NitroTrailOpacity;
								break;
								
							case 0:
								NitroTrailEffect[i].Emitters[0].Disabled = true;
								NitroTrailEffect[i].Emitters[0].Opacity = 0.0;
								break;
							
							case -1:
								NitroTrailEffect[i].SetBase(None);
								NitroTrailEffect[i].SmoothKill();
								NitroTrailEffect[i] = None;
								break;
						}
					}
				}	
			}
			
			//check if empty
			bEmptyCheck = true;
			for(i = 0; i<NitroTrailEffect.Length; i++)
			{
				if (NitroTrailEffect[i] != None)
				{
					bEmptyCheck = false;
					break;
				}
			}
			
			if (bEmptyCheck)
				NitroTrailEffect.Length = 0;
		}
	}
}

simulated final function bool IsONSVehicleEMPed(ONSVehicle V)
{
	local EMP_NormVehicle E;
	
	if (NVClient == None)
		return false;
	
	E = NVClient.BaseONSEMP;
	
	while (E != None)
	{
		if (E.Target == V)
			return true;
			
		E = E.Next;
	}
	
	return false;
}

simulated function LoadUserSettings()
{
	if (Owner != Level.GetLocalPlayerController())
		return;
	
	if (NVClient != None && NVClient.MyInteraction != None && NVClient.MyInteraction.MySettings != None)
	{
		AssistKeys.Length = 4;
		AssistKeys[0] = NVClient.MyInteraction.MySettings.NitroKey;
		AssistKeys[1] = NVClient.MyInteraction.MySettings.RepairKey;
		AssistKeys[2] = NVClient.MyInteraction.MySettings.ShieldKey;
		AssistKeys[3] = NVClient.MyInteraction.MySettings.MeepMeepKey;
		
		bNitroKeyEnabled = NVClient.MyInteraction.MySettings.bNitroKeyEnabled;
		bRepairKeyEnabled = NVClient.MyInteraction.MySettings.bRepairKeyEnabled;
		bShieldKeyEnabled = NVClient.MyInteraction.MySettings.bShieldKeyEnabled;
		bMeepMeepKeyEnabled = NVClient.MyInteraction.MySettings.bMeepMeepKeyEnabled;
		
		DisplayAssistKeys.Length = 4;
		DisplayAssistKeys[0] = byte(bNitroKeyEnabled && AssistKeys[0] != IK_None); //always nitro
		DisplayAssistKeys[1] = byte(bCanRepair && bRepairKeyEnabled && AssistKeys[1] != IK_None);
		DisplayAssistKeys[2] = byte(bCanShield && bShieldKeyEnabled && AssistKeys[2] != IK_None);
		DisplayAssistKeys[3] = byte(bMeepMeepKeyEnabled && AssistKeys[2] != IK_None);
		
		bDoStuntInfo = NVClient.MyInteraction.MySettings.bDoDaredevil && default.bDoStuntInfo;
	}
}

function Flip(vector HitNormal, float ForceScale)
{
	local float T;
	
	if (!bCanFlip)
		return;

	FlipTimeLeft = FlipTime;
	FlipScale = ForceScale;
	FlipAxis = HitNormal;
	
	//2D, and normal
	FlipAxis.Z = 0;
	T = FlipAxis.X;
	FlipAxis.X = -FlipAxis.Y;
	FlipAxis.Y = T;
	bVehicleInactive = false;
}

simulated function KApplyForce(out vector Force, out vector Torque)
{
	local float torqueScale;
	local vector worldUp;
	local KRigidBodyState RBState;
	
	Super(Vehicle).KApplyForce(Force, Torque);
			
	if (FlipTimeLeft > 0)
	{	
		KGetRigidBodyState(RBState);
		
		worldUp = QuatRotateVector(RBState.Quaternion, vect(0,0,1));
				
		// Torque scaled by how far over we are.
		// This will be between 0 and PI - so convert to between 0 and 1.
		torqueScale = Acos(worldUp Dot vect(0, 0, 1))/3.1416;
	
		Torque = FlipScale * FlipTorque * torqueScale * FlipAxis;
	
		//We're almost done, so quit flipping
		if (Abs(torqueScale) < 0.30)
			FlipTimeLeft = 0.0;
	}	

	//apply vehicle torque
	Force += NVVehicleForce;
	Torque += NVVehicleTorque;	
}

simulated event KImpact(Actor Other, vector Pos, vector ImpactVel, vector ImpactNorm)
{
	Super.KImpact(Other, Pos, ImpactVel, ImpactNorm);

	if ( Level.TimeSeconds > LastFenderBenderTime + 1 && NitroVehicle(Other) != None && NitroVehicle(Other).bDriving 
	     && PlayerController(Controller) != None && NitroVehicle(Other).GetTeamNum() != Controller.GetTeamNum()
	     && VSize(ImpactVel) > FenderBenderSpeed && (vector(Rotation) Dot vector(Other.Rotation)) < 0 )
	{
		LastFenderBenderTime = Level.TimeSeconds;
		PlayerController(Controller).ReceiveLocalizedMessage(class'ONSVehicleKillMessage', 7);
	}
}

function float ImpactDamageModifier()
{
  local float Multiplier;
  local vector X, Y, Z;

  GetAxes(Rotation, X, Y, Z);
  if (ImpactInfo.ImpactNorm Dot Z > 0.0)
		Multiplier = 1.0 - (ImpactInfo.ImpactNorm Dot Z);
  else
		Multiplier = 1.0;

  return Super.ImpactDamageModifier() * Multiplier;
}

simulated function DrawHUD(Canvas C)
{
	local float JumpChargeAmount, SpinChargeAmount, BarHeight;
	local PlayerController PC;
	local float XL, YL, PosY, LineHeight;
	local float IconSize, BarXLen, BarXCharge, BarYLen, BarBorder;
	local Font KeyFont;
	local float KeyFontHeight;
	local int KeyFontType;
	local float WidgetXOffset;
	local float WidgetsXSize, WidgetsYSize;
	local bool bDispAnyNote, bWeaponChargeBar;
	local string AssistKey, CountText, MagText;
	local int i, DotPos;

	//custom charging bar
	bShowChargingBar = false; //weapon override

  Super.DrawHUD(C);

	// Don't draw if we are dead, scoreboard is visible, etc
	PC = PlayerController(Controller);
	if ( Health < 1 || PC == None || PC.myHUD == None || PC.MyHUD.bShowScoreboard)
		return;

	if (bAllowChargingJump)
	{
		// Draw background box
		C.Style = ERenderStyle.STY_Alpha;
	
		C.SetPos( JumpMeterOriginX * C.ClipX, JumpMeterOriginY * C.ClipY );
	
		C.DrawColor = C.MakeColor(0,0,0,150);
		C.DrawTile( Texture'HudContent.Generic.HUD', JumpMeterWidth * C.ClipX, JumpMeterHeight * C.ClipY, 251, 211, 83, 44);
	
		// Draw charge bars
		C.Style = ERenderStyle.STY_Normal;
	
		BarHeight = 0.5 * (JumpMeterHeight - (3*JumpMeterSpacing));
	
		JumpChargeAmount = FClamp( JumpForce/MaxJumpForce, 0.0, 1.0 );
		C.DrawColor	= JumpMeterColor;
		C.SetPos( (JumpMeterOriginX+JumpMeterSpacing) * C.ClipX, (JumpMeterOriginY+JumpMeterSpacing) * C.ClipY );
		C.DrawTile(JumpMeterTexture, (JumpMeterWidth-(2*JumpMeterSpacing)) * C.ClipX * JumpChargeAmount, BarHeight * C.ClipY, 0, 0, JumpMeterTexture.USize, JumpMeterTexture.VSize*JumpChargeAmount);
	
		SpinChargeAmount = FClamp( Abs(JumpSpin)/MaxJumpSpin, 0.0, 1.0 );
		C.DrawColor	= SpinMeterColor;
		C.SetPos( (JumpMeterOriginX+JumpMeterSpacing) * C.ClipX, (JumpMeterOriginY+(2*JumpMeterSpacing)+BarHeight) * C.ClipY );
		C.DrawTile(JumpMeterTexture, (JumpMeterWidth-(2*JumpMeterSpacing)) * C.ClipX * SpinChargeAmount, BarHeight * C.ClipY, 0, 0, JumpMeterTexture.USize, JumpMeterTexture.VSize*SpinChargeAmount);
	}
	
	if (PC.myHUD.bShowLocalStats)
		return;
	
	//draw nitro bar	
	BarXLen = C.ClipX*0.15;
	BarYLen = BarXLen / 5;
	BarBorder = 3.0;
	
	IconSize = BarYLen - 2*BarBorder;
	
	//font
	GetSuitableFontForHeight(C, IconSize*0.5, KeyFont, KeyFontHeight, KeyFontType);
	
	C.Font = KeyFont;
	
	//background
	C.DrawColor = C.MakeColor(0,0,0,180);
	
	if (!(bToggleableShield && ShieldChargeRate > 0 && (Level.NetMode == NM_Standalone || NumPassengers() >= MinimunShieldPassengers)) && ActiveWeapon < Weapons.Length)
		bWeaponChargeBar = Weapons[ActiveWeapon].bShowChargingBar || WeaponNitroConsumption > 0;
	else
		bWeaponChargeBar = false;
	
	if (((bToggleableShield && ShieldChargeRate > 0 && (Level.NetMode == NM_Standalone || NumPassengers() >= MinimunShieldPassengers)) || bWeaponChargeBar || WeaponNitroConsumption > 0) && NitroChargeRate > 0)
	{
		C.SetPos(C.ClipX - (BarXLen + 2*BarBorder + IconSize), C.ClipY - 2*BarYLen);
		C.DrawTile(Texture'HudContent.Generic.HUD', BarXLen + 2*BarBorder + IconSize, 2*BarYLen, 251, 211, 0, 0);
	}
	else if (NitroChargeRate > 0)
	{
		C.SetPos(C.ClipX - (BarXLen + 2*BarBorder + IconSize), C.ClipY - 2*BarYLen);
		C.DrawTile(Texture'HudContent.Generic.HUD', BarXLen + 2*BarBorder + IconSize, BarYLen, 251, 211, 0, 0);
	}
	else if (bToggleableShield || bWeaponChargeBar)
	{
		C.SetPos(C.ClipX - (BarXLen + 2*BarBorder + IconSize), C.ClipY - BarYLen);
		C.DrawTile(Texture'HudContent.Generic.HUD', BarXLen + 2*BarBorder + IconSize, BarYLen, 251, 211, 0, 0);
	}
	
	//WEAPON
	
	if (bWeaponChargeBar)
	{
		//bar
		C.DrawColor = C.MakeColor(0,255,0,255);
		
		if (bWeaponChargeBar)
			BarXCharge = (BarXLen-BarBorder) * Weapons[ActiveWeapon].ChargeBar();
		
		//icon
		if (bZapped || bRcvrShielded || (WeaponNitroConsumption > NitroCharge && WeaponNitroConsumption > 0 && Weapons[ActiveWeapon].ChargeBar() == 0) )
			C.DrawColor = C.MakeColor(255,128,128,255);
		else
			C.DrawColor = C.MakeColor(255,255,255,255);
			
		C.SetPos(C.ClipX - (BarXLen + IconSize + BarBorder), C.ClipY - (BarYLen - BarBorder));
		C.DrawTile(WeaponIcon, IconSize, IconSize,0,0,64,64);
		
		if (WeaponNitroConsumption > 0 && WeaponNitroConsumption > NitroCharge && Weapons[ActiveWeapon].ChargeBar() == 0) 
		{
			C.DrawColor = C.MakeColor(255,0,0,255);
			C.StrLen(ChangeNitroString, XL, YL);
			C.SetPos(C.ClipX - (BarXLen-BarBorder), C.ClipY - (BarYLen - BarBorder) + IconSize*3/4 - YL/2);
			C.DrawText(ChangeNitroString);
		}
		else if (NVClient != None && NVClient.MyInteraction.MySettings.bDrawKeys)
		{
			C.DrawColor = C.MakeColor(0,255,0,255);
			AssistKey = class'GameInfo'.static.GetKeyBindName("Fire",PC);
			C.StrLen(AssistKey, XL, YL);
			C.SetPos(C.ClipX - (BarXLen-BarBorder), C.ClipY - (BarYLen - BarBorder) + IconSize*3/4 - YL/2);
			C.DrawText(AssistKey);
		}
		
		//key
		if (bWeaponChargeBar)
		{
			C.DrawColor = C.MakeColor(0,255,0,255);
			
			if ((NVClient != None && NVClient.MyInteraction.MySettings.bDrawKeys) || (WeaponNitroConsumption > 0))
				C.SetPos(C.ClipX - (BarXCharge + BarBorder), C.ClipY - (BarYLen - BarBorder));
			else
				C.SetPos(C.ClipX - (BarXCharge + BarBorder), C.ClipY - (BarYLen - BarBorder) + IconSize/4);
			
			//ysize of the actual bar is half of iconsize
			C.DrawTile( Texture'HudContent.Generic.HUD', BarXCharge, IconSize/2, 251, 211, 83, 44);
		}
	}
	
	//TOGGLEABLE SHIELD
	if (bToggleableShield && ShieldChargeRate > 0 && (Level.NetMode == NM_Standalone || NumPassengers() >= MinimunShieldPassengers))
	{
		//bar
		BarXCharge = (BarXLen-BarBorder) * ShieldChargeBar();
		
		//icon
		if (bZapped || bRcvrShielded || ShieldCharge < ShieldCost)
			C.DrawColor = C.MakeColor(255,128,128,255);
		else
			C.DrawColor = C.MakeColor(255,255,255,255);
			
		C.SetPos(C.ClipX - (BarXLen + IconSize + BarBorder), C.ClipY - (BarYLen - BarBorder));
		C.DrawTile(ShieldIcon, IconSize, IconSize,0,0,64,64);
		
		C.DrawColor = C.MakeColor(64,255,255,255);
		
		//key
		if (DisplayAssistKeys[2] != 0 && NVClient != None && NVClient.MyInteraction.MySettings.bDrawKeys)
		{
			AssistKey = Caps(class'Interactions'.static.GetFriendlyName(AssistKeys[2]));
			C.StrLen(AssistKey, XL, YL);
			C.SetPos(C.ClipX - (BarXLen-BarBorder), C.ClipY - (BarYLen - BarBorder) + IconSize*3/4 - YL/2);
			C.DrawText(AssistKey);
			C.SetPos(C.ClipX - (BarXCharge + BarBorder), C.ClipY - (BarYLen - BarBorder));
		}
		else
			C.SetPos(C.ClipX - (BarXCharge + BarBorder), C.ClipY - (BarYLen - BarBorder) + IconSize/4);
			
		C.DrawTile( Texture'HudContent.Generic.HUD', BarXCharge, IconSize/2, 251, 211, 83, 44);
	}
	
	//NITRO
	
	if (NitroChargeRate > 0)
	{
		//bar - prepare
		BarXCharge = (BarXLen-BarBorder) * ChargeBar();
					
		if (!bZapped && (bToggleableShield || !bShielded) && (NitroCharge >= NitroActivationThreshold || bNitro) )
			C.DrawColor = C.MakeColor(255,255,255,255);
		else
			C.DrawColor = C.MakeColor(255,128,128,255);
		
		C.SetPos(C.ClipX - (BarXLen + IconSize + BarBorder), C.ClipY - (2*BarYLen - BarBorder));
		C.DrawTile(NitroIcon, IconSize, IconSize,0,0,64,64);
		
		//key & bar - draw
		if (DisplayAssistKeys[0] != 0 && NVClient != None &&  NVClient.MyInteraction.MySettings.bDrawKeys)
		{
			AssistKey = Caps(class'Interactions'.static.GetFriendlyName(AssistKeys[0]));
			C.DrawColor = C.MakeColor(255,255,0,255);
			C.StrLen(AssistKey, XL, YL);
			C.SetPos(C.ClipX - (BarXLen-BarBorder), C.ClipY - (2*BarYLen - BarBorder) + IconSize*3/4 - YL/2);
			C.DrawText(AssistKey);	
			C.SetPos(C.ClipX - (BarXCharge + BarBorder), C.ClipY - (2*BarYLen - BarBorder));
		}
		else
			C.SetPos(C.ClipX - (BarXCharge + BarBorder), C.ClipY - (2*BarYLen - BarBorder) + IconSize/4);
		
		if (NitroCharge >= NitroActivationThreshold)
			C.DrawColor = C.MakeColor(255,255,0,255);
		else
			C.DrawColor = C.MakeColor(255,byte(NitroCharge/NitroActivationThreshold * 255),0,255); //nitro = NitroActivationThreshold -> yellow; nitro = 0 -> red
			
		//ysize of the actual bar is half of iconsize
		C.DrawTile( Texture'HudContent.Generic.HUD', BarXCharge, IconSize/2, 251, 211, 83, 44);
	}

	IconSize*=1.5;
	WidgetXOffset = IconSize + BarBorder;
	WidgetsYSize = IconSize + 2*BarBorder + IconSize/4; //IconSize/4 for font height (to keep it same as in previous case)
		
	if (NVClient != None && NVClient.MyInteraction.MySettings.bDrawKeys)
		WidgetsYSize += IconSize/4;
	
	//SHIELD & REPAIR
	if ((bCanShield && !bToggleableShield) || bCanRepair)
	{
		WidgetsXSize = 2*BarBorder + IconSize;
		
		if ((bCanShield && !bToggleableShield) && bCanRepair)
			WidgetsXSize += IconSize + BarBorder;
				
		//background
		C.DrawColor = C.MakeColor(0,0,0,180);
		C.SetPos(C.ClipX - WidgetsXSize, C.ClipY - 2*BarYLen - WidgetsYSize);
		C.DrawTile(Texture'HudContent.Generic.HUD', WidgetsXSize, WidgetsYSize, 251, 211, 0, 0);
		
		//SHIELD
		if (bCanShield && !bToggleableShield)
		{
			if (bShielded)
				C.DrawColor = C.MakeColor(64,255,255,255);
			else if (!bZapped && NitroCharge >= ShieldCost && ShieldsLeft > 0 && (Level.NetMode == NM_Standalone || NumPassengers() >= MinimunShieldPassengers))
				C.DrawColor = C.MakeColor(255,255,255,255);
			else
				C.DrawColor = C.MakeColor(255,128,128,255);
			
			//icon
			C.SetPos(C.ClipX - WidgetXOffset, C.ClipY - 2*BarYLen - WidgetsYSize + IconSize/4 + BarBorder);
			C.DrawTile(ShieldIcon, IconSize, IconSize,0,0,64,64);
			
			//strength
			if (bShielded)
			{
				MagText = string(ShieldExpirationTime - Level.TimeSeconds);
				C.DrawColor = C.MakeColor(64,255,255,255);
			}
			else
			{
				if (ShieldsLeft > 0)
					MagText = string(ShieldDuration);
				else
					MagText = "";
				C.DrawColor = C.MakeColor(255,255,0,255);
			}
			
			// Do 1 decimal only
			if (MagText != "")
			{
				DotPos = InStr(MagText, ".");
				if (DotPos != -1)
					MagText = Left(MagText, DotPos + 2);
				
				C.TextSize(MagText, XL, YL);
				C.SetPos(C.ClipX - WidgetXOffset + IconSize/2 - XL/2, C.ClipY - 2*BarYLen - WidgetsYSize + BarBorder/2);
				C.DrawText(MagText);
			}
						
			//draw count
			CountText = "x" $ string(ShieldsLeft);
			C.TextSize(CountText, XL, YL);
			
			if (ShieldsLeft == 0)
				C.DrawColor = C.MakeColor(255,0,0,255);
			else
				C.DrawColor = C.MakeColor(255,255,0,255);
				
			C.SetPos(C.ClipX - WidgetXOffset + IconSize - XL - BarBorder, C.ClipY - 2*BarYLen - WidgetsYSize + IconSize/4 + IconSize - YL); //in y there is + and - BarBorder
			C.DrawText(CountText);
			
			
			//key
			if (DisplayAssistKeys[2] != 0 && NVClient != None && NVClient.MyInteraction.MySettings.bDrawKeys)
			{
				AssistKey = Caps(class'Interactions'.static.GetFriendlyName(AssistKeys[2]));
				C.DrawColor = C.MakeColor(255,255,0,255);
				C.StrLen(AssistKey, XL, YL);
				C.SetPos(C.ClipX - WidgetXOffset + IconSize/2 - XL/2, C.ClipY - 2*BarYLen - WidgetsYSize + IconSize + IconSize/4 + BarBorder/2);
				C.DrawText(AssistKey);
			}
			
			WidgetXOffset += IconSize + BarBorder;
		}
		
		//REPAIR
		if (bCanRepair)
		{
			if ( !bZapped && (NitroCharge >= RepairCost && RepairsLeft > 0 && Level.TimeSeconds > RepairCooldownTime ))
				C.DrawColor = C.MakeColor(255,255,255,255);
			else
				C.DrawColor = C.MakeColor(255,128,128,255);

			//icon
			C.SetPos(C.ClipX - WidgetXOffset, C.ClipY - 2*BarYLen - WidgetsYSize + IconSize/4 + BarBorder);
			C.DrawTile(RepairIcon, IconSize, IconSize,0,0,64,64);
			
			//strength
			if (RepairsLeft > 0)
			{
				MagText = "+" $ string(RepairAmount);
				C.DrawColor = C.MakeColor(255,255,0,255);
				
				C.TextSize(MagText, XL, YL);
				C.SetPos(C.ClipX - WidgetXOffset + IconSize/2 - XL/2, C.ClipY - 2*BarYLen - WidgetsYSize + BarBorder/2);
				C.DrawText(MagText);
			}
			
			//draw count
			CountText = "x" $ string(RepairsLeft);
			C.StrLen(CountText, XL, YL);
			
			if (RepairsLeft == 0)
				C.DrawColor = C.MakeColor(255,0,0,255);
			else
				C.DrawColor = C.MakeColor(255,255,0,255);
				
			C.SetPos(C.ClipX - WidgetXOffset + IconSize - XL - BarBorder, C.ClipY - 2*BarYLen - WidgetsYSize + IconSize/4 + IconSize - YL); //in y there is + and - BarBorder
			C.DrawText(CountText);
			
			//key
			if (DisplayAssistKeys[1] != 0 && NVClient != None && NVClient.MyInteraction.MySettings.bDrawKeys)
			{
				AssistKey = Caps(class'Interactions'.static.GetFriendlyName(AssistKeys[1]));
				C.DrawColor = C.MakeColor(255,255,0,255);
				C.StrLen(AssistKey, XL, YL);
				C.SetPos(C.ClipX - WidgetXOffset + IconSize/2 - XL/2, C.ClipY - 2*BarYLen - WidgetsYSize + IconSize + IconSize/4 + BarBorder/2);
				C.DrawText(AssistKey);
			}
			
			WidgetXOffset += IconSize + BarBorder;
		}
	}	
	
	C.DrawColor = C.MakeColor(255,255,255,255);
	
	C.Font = PC.myHUD.GetConsoleFont(C);
	C.TextSize("A", XL, LineHeight);	
	PosY = C.ClipY - 2*BarYLen - WidgetsYSize - 2*LineHeight;
			
	if (MessageDeliveryTime > Level.TimeSeconds)
	{
		C.Font = PC.myHUD.GetConsoleFont(C);	
		bDispAnyNote = false;
		
		for (i = VehicleNotes.Length - 1; i >= 0; i--)
		{
			C.StrLen(VehicleNotes[i], XL, YL);		
			C.SetPos(C.ClipX-XL-5,PosY);
			C.DrawText(VehicleNotes[i]);
			PosY -= LineHeight + 5;
			bDispAnyNote = true;
		}
		
		if (bDispAnyNote)
			PosY -= LineHeight + 5;
			
		
		C.DrawColor = C.MakeColor(255,255,0,255);
		C.TextSize(VehicleNameString, XL, YL);
		C.SetPos(C.ClipX-XL-5,PosY);
		C.DrawText(VehicleNameString);
		
	}
}

simulated function GetSuitableFontForHeight(Canvas C, float maxHeight, out Font F, out float fontHeight, out int Type)
{
	local int i;
	local Font F2, Orig;
	local float XL,YL;
	
	Orig = C.Font;
	
	for (i = 8; i >= 0; i--)
	{
		F2 = class'HudBase'.static.LoadFontStatic(i);
		C.Font = F2;
		C.StrLen("X", XL, YL);

		if (YL >= maxHeight)
			break;
			
		F = F2;
		fontHeight = YL;
		Type = i;
	}
	
	C.Font = Orig;
}

//if bAllowChargingJump is true, this will be called just BEFORE the vehicle does a jump
simulated event Jumping()
{
	ClientPlayForceFeedback(JumpFeedbackForce);

	if( JumpSound != None )
		PlaySound( JumpSound,, 2.5*TransientSoundVolume );
}

simulated event SetWheelsScale(float NewScale)
{
	local int i;

	Super.SetWheelsScale(NewScale);

	if(!bAllowBigWheels)
		return;

	for(i=0; i<Wheels.Length; i++)
		SetBoneScale(i, NewScale * WheelScaleModifier, Wheels[i].BoneName);
}

function int LimitPitch(int pitch)
{
	if (bAllowAirControl && !bVehicleOnGround)
		return pitch;

	return Super.LimitPitch(pitch);
}

simulated function ChangeGear(bool bReverse)
{
	// If we want reverse, but aren't there already, and the engine is idling, change to it.
	if(bReverse && Gear != 0)// && EngineRPM < 100)
	{
		Gear = 0;
		return;
	}

	// If we want forwards, but are in reverse, and the engine is idling, change to it.
	if(!bReverse && Gear == 0)// && EngineRPM < 100)
	{
		Gear = 1;
		return;
	}

	// No gear changes in reverse!
	if(Gear == 0)
		return;

	// Forwards...
	if( EngineRPM > ChangeUpPoint && Gear < NumForwardGears )
		Gear++;
	
	else if( EngineRPM < ChangeDownPoint && Gear > 1 )
		Gear--;
}

simulated function float ChargeBar()
{
	return FMin(NitroCharge / 100, 1.0);
}

simulated function float ShieldChargeBar()
{
	return FMin(ShieldCharge / 100, 1.0);
}

// Put stuff from the server's version of the car into a struct to send to the client and sync it's version of the car.
function PackKarmaState(KRigidBodyState RBState)
{	
	if (bHasBeenAwake &&
	(MyKarmaState.ChassisPosition != KRBVecToVector(RBState.Position)
	|| MyKarmaState.ChassisLinVel != 10 * KRBVecToVector(RBState.LinVel)
	/*|| MyKarmaState.ChassisQuaternion != RBState.Quaternion
	|| MyKarmaState.ChassisAngVel != 1000 * KRBVecToVector(RBState.AngVel)*/))
	{
		MyKarmaState.ChassisPosition = KRBVecToVector(RBState.Position);
		MyKarmaState.ChassisQuaternion = RBState.Quaternion;
		MyKarmaState.ChassisLinVel = 10 * KRBVecToVector(RBState.LinVel);
		MyKarmaState.ChassisAngVel = 1000 * KRBVecToVector(RBState.AngVel);	
	}
}

function PackState()
{		
	//don't replicate if not awake
	bIsAwake = KIsAwake();
	if( !bIsAwake )
		return;
	
	bHasBeenAwake = true;
	
	if (bDriving || bDemoRecording)
	{
		if (VehicleMode == VM_Driving)
			PackStateDrv();
		else if (VehicleMode == VM_Flying)
			PackStateFly();
			
		if (bToggleableShield)
			ShieldChargeRep = FloatToHalfRangeByte(ShieldCharge / 100);
	}
}

function PackStateDrv()
{
	local VehicleStateDrv NewState;
	
	NewState.ServerHandbrake = FloatToRangeByte(OutputPitch);
	NewState.ServerBrake = FloatToHalfRangeByte(OutputBrake);
	NewState.ServerGas = FloatToHalfRangeByte(OutputGas);
	NewState.ServerGear = Gear;
	NewState.ServerSteering = FloatToRangeByte(OutputSteering);
	NewState.NitroCharge = FloatToHalfRangeByte(NitroCharge / 100);
	NewState.Flags = 0;
	
	if (bNitro)
		NewState.Flags = NewState.Flags | NVSTATE_FLAG_NITRO;
	
	if (bShielded)
		NewState.Flags = NewState.Flags | NVSTATE_FLAG_SHIELDED;
		
	if (bRcvrShielded)
		NewState.Flags = NewState.Flags | NVSTATE_FLAG_RCVR_SHIELDED;
		
	if (bZapped)
		NewState.Flags = NewState.Flags | NVSTATE_FLAG_ZAPPED;
	
	//Forward when driving
	if (bDriving)
		DriverViewYaw = Rotation.Yaw;
				
	MyVehicleStateDrv = NewState;
}

function PackStateFly()
{
	local VehicleStateFly NewState;
	
	NewState.ServerThrust = FloatToRangeByte(OutputThrust);
	NewState.ServerStrafe = FloatToRangeByte(OutputStrafe);
	NewState.ServerRise = FloatToRangeByte(OutputRise);

	NewState.NitroCharge = FloatToHalfRangeByte(NitroCharge / 100);
	NewState.Flags = 0;
	
	if (bNitro)
		NewState.Flags = NewState.Flags | NVSTATE_FLAG_NITRO;
	
	if (bShielded)
		NewState.Flags = NewState.Flags | NVSTATE_FLAG_SHIELDED;
		
	if (bRcvrShielded)
		NewState.Flags = NewState.Flags | NVSTATE_FLAG_RCVR_SHIELDED;
		
	if (bZapped)
		NewState.Flags = NewState.Flags | NVSTATE_FLAG_ZAPPED;

	NewState.ServerViewPitch = DriverViewPitch;
	NewState.ServerViewYaw = DriverViewYaw;
	
	MyVehicleStateFly = NewState;
}

simulated function SpecialCalcBehindView(PlayerController PC, out actor ViewActor, out vector CameraLocation, out rotator CameraRotation )
{
	local vector CamLookAt, HitLocation, HitNormal, OffsetVector;
	local Actor HitActor;
	local vector x, y, z;
	
	if (VehicleMode != VM_Flying)
	{
		Super.SpecialCalcBehindView(PC, ViewActor, CameraLocation, CameraRotation);
		return;
	}
	
	if (DesiredTPCamDistance < TPCamDistance)
		TPCamDistance = FMax(DesiredTPCamDistance, TPCamDistance - CameraSpeed * (Level.TimeSeconds - LastCameraCalcTime));
	else if (DesiredTPCamDistance > TPCamDistance)
		TPCamDistance = FMin(DesiredTPCamDistance, TPCamDistance + CameraSpeed * (Level.TimeSeconds - LastCameraCalcTime));
	
	 GetAxes(PC.Rotation, x, y, z);
	ViewActor = self;
	CamLookAt = GetCameraLocationStart() + (TPCamLookat >> Rotation) + TPCamWorldOffset;
	
	OffsetVector = vect(0, 0, 0);
	OffsetVector.X = -1.0 * TPCamDistance;
	
	CameraLocation = CamLookAt + (OffsetVector >> PC.Rotation);
	
	HitActor = Trace(HitLocation, HitNormal, CameraLocation, Location, true, vect(40, 40, 40));
	
	if ( HitActor != None
	     && (HitActor.bWorldGeometry || HitActor == GetVehicleBase() || Trace(HitLocation, HitNormal, CameraLocation, Location, false, vect(40, 40, 40)) != None) )
		CameraLocation = HitLocation;
	
	CameraRotation = Normalize(PC.Rotation + PC.ShakeRot);
	CameraLocation = CameraLocation + PC.ShakeOffset.X * x + PC.ShakeOffset.Y * y + PC.ShakeOffset.Z * z;
}

function bool FastVehicle()
{
	return (VehicleMode == VM_Flying) || (VehicleMPH > 25.0);
}

function bool RecommendLongRangedAttack()
{
	return (VehicleMode == VM_Flying) || (VehicleMPH > 25.0);
}

function Fire(optional float F)
{
	if (bZapped || bRcvrShielded)
		return;
	
	Super.Fire(F);
}

function AltFire(optional float F)
{
	if (bZapped || bRcvrShielded)
		return;
	
	Super.AltFire(F);
}

static function StaticPrecache(LevelInfo L)
{
	L.AddPrecacheMaterial(Material'NitroVehicles_rc.Skid.SkidMark');
	
	Super.StaticPrecache(L);
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Material'NitroVehicles_rc.Skid.SkidMark');
	
	Super.UpdatePrecacheMaterials();
}

defaultproperties
{
  SoundVolume=255
	DustSlipRate=2.8
	DustSlipThresh=50.0
	NumForwardGears=4

	StolenAnnouncement=Car_jacked
	bCanFlip=true
	bHasBeenAwake=false

	CenterSpringRangePitch=5000
	CenterSpringRangeRoll=5000

	MaxJumpForce=200000.0
	MaxJumpSpin=30000.0
	JumpChargeTime=1.0
	JumpFeedbackForce="HoverBikeJump"
	JumpSound=sound'ONSVehicleSounds-S.Hydraulic10'

	bSpecialHUD=True
	JumpMeterOriginX=0.275
	JumpMeterOriginY=0.943
	JumpMeterHeight=0.057
	JumpMeterWidth=0.136
	JumpMeterSpacing=0.01
	JumpMeterTexture=Texture'Engine.WhiteTexture'
	JumpMeterColor=(R=215,G=0,B=0,A=255)
	SpinMeterColor=(R=0,G=100,B=215,A=255)

	MinAirControlDamping=0.1
	FenderBenderSpeed=750.0
	
	VehicleNotes[0]="Keys can be assigned in Nitro Vehicles menu tab."
	ChangeNitroString="CHARGE NITRO!!!"
	
	NitroTrailOpacity=0.7
	NitroActivationThreshold=30
	NitroChargeRate=9
	NitroDischargeRate=30
	NitroMinVelToCharge=-99999
	RepairCost=45
	ShieldCost=45
	RepairAmount=250
	ShieldDuration=5.0
	RcvrShieldDuration=4.5
	ZapDuration=6.5
	ShieldChargeRate=7
	ShieldMinVelToCharge=-99999
	bVehicleInactive=True	
	SlopeForceModifier=(Points=((InVal=0.0,OutVal=1.0),(InVal=7168,OutVal=1.0),(InVal=10240,OutVal=0.0)))
	
	VehicleMode=VM_Driving
	bNoModeSwitch=false
	
	DrivingVelocityLimit=5000
	FlyingVelocityLimit=5000
	NitroDrivingVelocityLimit=5000
	NitroFlyingVelocityLimit=5000
	DesiredVelocityLimit=5000
	CurrentVelocityLimit=5000
	VelocityLimitTransition=1000
	
	NitroIcon=Texture'nv_nitro'
	WeaponIcon=Texture'nv_gun'
	RepairIcon=Texture'nv_repair'
	ShieldIcon=Texture'nv_shield'
	
	bOldVehicleOnGround=True
	DaredevilMessageClass=class'NitroDaredevilMessage'
	DaredevilThreshInAirSpin=100.0
	DaredevilThreshInAirPitch=300.0
	DaredevilThreshInAirRoll=300.0
	DaredevilThreshInAirTime=4.0
	DaredevilThreshInAirDistance=51.0
	
	FlyThrusterEffectClass=class'NitroThruster'
	FlyStreamerEffectClass=class'ONSAttackCraftStreamer'
	
	UserProfileName=""
	UserBrakingMod=1.0
	UserBouncingMod=1.0
	UserSteeringMod=1.0
	
	UpsideDownDamage=1
	MinimunShieldPassengers=1
	
	HornInterval=10
}
