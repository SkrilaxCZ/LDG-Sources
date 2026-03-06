class NitroRVEMPGun extends NitroRVEMPGunBase;

var float NitroConsumption;
var	float	StartHoldTime, MaxHoldTime;
var	bool	bHoldingFire, bFiredThisTime, bClientAllowFire;
var	class<FX_EMP_AimLaser> TeamAimLaserClasses[2];
var	FX_EMP_AimLaser	AimLaser;
var	Sound	ChargingSound, ReleaseSound;

simulated function Tick(float deltaTime)
{
	local NitroVehicle ScorpOwner;
	
	Super.Tick(deltaTime);

	if (bActive && Owner != None && Owner.IsA('NitroVehicle'))
	{
  	ScorpOwner = NitroVehicle(Owner);
  	ScorpOwner.WeaponNitroConsumption = NitroConsumption;
  }
}

simulated function float ChargeBar()
{
	if ( bHoldingFire )
		return (FMin(Level.TimeSeconds - StartHoldTime, MaxHoldTime) / MaxHoldTime);
	else
		return 0;
}

simulated function Destroyed()
{
	KillLaserBeam();
	Super.Destroyed();
}

function PlayFiring()
{
	AmbientSound = None;
	PlaySound(ReleaseSound, SLOT_None, FireSoundVolume/255.0,,,, False);
}

function PlayChargeUp()
{
	AmbientSound = ChargingSound;
	bFiredThisTime = false;
}

function PlayRelease()
{
	AmbientSound = None;
}

function SpawnLaserBeam()
{
	CalcWeaponFire();
	
	if (Vehicle(Owner) != None && Vehicle(Owner).Team < 2)
  	AimLaser = Spawn(TeamAimLaserClasses[Vehicle(Owner).Team], Self,, WeaponFireLocation, WeaponFireRotation);
  else
  	AimLaser = Spawn(TeamAimLaserClasses[0], Self,, WeaponFireLocation, WeaponFireRotation);
}

simulated function UpdateLaserBeamLocation(out vector Start, out vector HitLocation)
{
	local vector	HitNormal;
	local rotator	Dir;

	CalcWeaponFire();
	Start		= WeaponFireLocation;
	Dir			= WeaponFireRotation;
	HitLocation	= vect(0,0,0);
	
	//No offset trace for the aiming laser
	bDoOffsetTrace = false;
	SimulateTraceFire(Start, Dir, HitLocation, HitNormal);
	bDoOffsetTrace = default.bDoOffsetTrace;
}

function KillLaserBeam()
{
	if ( AimLaser != None )
	{
		AimLaser.Destroy();
		AimLaser = None;
	}
}

event bool AttemptFire(Controller C, bool bAltFire)
{
	local NitroVehicle ScorpOwner;
	
  if(Role != ROLE_Authority || bForceCenterAim)
		return false;

	if (FireCountdown <= 0)
	{
		//check nitro status
			
		if (Owner != None && Owner.IsA('NitroVehicle'))
  	{
    	ScorpOwner = NitroVehicle(Owner);
    	
    	if (ScorpOwner.NitroCharge < NitroConsumption)
    	{
    		if (ScorpOwner.Controller != None && ScorpOwner.Controller.IsA('PlayerController'))
					PlayerController(ScorpOwner.Controller).ReceiveLocalizedMessage(class'NitroVehiclesNoCampMessage', 0);
    		
    		FireCountdown = 1;
    		return false;
    	}
    	else
    		ScorpOwner.NitroCharge -= NitroConsumption;
    }
    else
    	return False; //some error
		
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

	    return True;
	}

	return False;
}

state InstantFireMode
{
	simulated function ClientStartFire(Controller C, bool bAltFire)
	{
		if ( Role < ROLE_Authority && FireCountdown <= 0 )
		{
			if ( Owner == None || !Owner.IsA('NitroVehicle') || NitroVehicle(Owner).NitroCharge < NitroConsumption)
			{
				FireCountdown = 1.0;
				SetTimer(1.0, false);
			}
			else
			{
				bHoldingFire	= true;
				StartHoldTime	= Level.TimeSeconds;
				SetTimer(MaxHoldTime, false);
			}
		}
		else
			SetTimer(FireCountDown, false);	// synch to starthold matches server (done in timer)
	}

	simulated function Timer()
	{
		if ( !bHoldingFire )
		{
			if ( Role < Role_Authority)
			{
				if ( Owner == None || !Owner.IsA('NitroVehicle') || NitroVehicle(Owner).NitroCharge < NitroConsumption)
				{
					FireCountdown = 1.0;
					SetTimer(1.0, false);
				}
				else
				{
					bHoldingFire	= true;
					StartHoldTime	= Level.TimeSeconds;
					SetTimer(MaxHoldTime, false);
				}
			}
			return;
		}

		bHoldingFire	= false;
		FireCountdown	= FireInterval;
		SetTimer(FireInterval, false);

		if ( Role == ROLE_Authority )
		{
			KillLaserBeam();
			CalcWeaponFire();
			PlayFiring();

			if ( AmbientEffectEmitter != None )
				AmbientEffectEmitter.SetEmitterStatus( true );

			TraceFire(WeaponFireLocation, WeaponFireRotation);
		}
	}

	simulated function ClientStopFire(Controller C, bool bWasAltFire)
	{
		//log("ClientStopFire");
		Super.ClientStopFire(C, bWasAltFire);

		if ( bHoldingFire )
		{
			bHoldingFire	= false;
			FireCountdown	= FireInterval;
			ClientPlayForceFeedback("BioRifleFire");
		}
		
		SetTimer(0, false);
	}

	function Fire(Controller C)
	{
		NetUpdateTime = Level.TimeSeconds - 1;

		if (!bHoldingFire)
		{
			PlayChargeUp();
			StartHoldTime	= Level.TimeSeconds;
			bHoldingFire	= true;
			SetTimer(MaxHoldTime, false );
			SpawnLaserBeam();
		}
	}

	function CeaseFire(Controller C)
	{
		KillLaserBeam();
		
		if (bHoldingFire)
		{
			if ( Role == Role_Authority )
				PlayRelease();
			
			if (Owner != None && Owner.IsA('NitroVehicle') && !bFiredThisTime)
  			NitroVehicle(Owner).RegenNitro(NitroConsumption);
			
			SetTimer(0, false);
			bHoldingFire	= false;
			FireCountdown	= 1.0;
		}
	}
}

function TraceFire(Vector Start, Rotator Dir)
{
	local EMP_NormVehicle E;
  local Vector X, End, HitLocation, HitNormal;
  local Actor Other;
  local int Damage;

  X = Vector(Dir);
  End = Start + TraceRange * X;

  //skip past vehicle driver
  if (ONSVehicle(Instigator) != None && ONSVehicle(Instigator).Driver != None)
  {
  	ONSVehicle(Instigator).Driver.bBlockZeroExtentTraces = False;
   	Other = Trace(HitLocation, HitNormal, End, Start, True);
   	ONSVehicle(Instigator).Driver.bBlockZeroExtentTraces = true;
  }
  else
		Other = Trace(HitLocation, HitNormal, End, Start, True);

  if (Other != None)
  {
		if (!Other.bWorldGeometry)
    {
      Damage = (DamageMin + Rand(DamageMax - DamageMin));
        		
  		//Nitro vehicle -> ONS vehicle
  		if (Owner != None && Owner.IsA('NitroVehicle') && (Other.IsA('ONSVehicle') && !Other.IsA('NitroVehicle')) && ( !Level.Game.bTeamGame || (NitroVehicle(Owner).GetTeamNum() != ONSVehicle(Other).GetTeamNum()) ))
  		{
  			if (!NitroVehicle(Owner).IsONSVehicleEMPed(ONSVehicle(Other)))
  			{
	  			E = Spawn(class'EMP_NormVehicle');
	  			E.Register(NitroVehicle(Owner).NVClient);
	  			E.DisableTarget(ONSVehicle(Other));
	  			NitroVehicle(Owner).RegenNitro(NitroConsumption);
	  		}
  		}
  		else
  		{
  			//Nitro vehicle -> Nitro vehicle      
      	if (Owner != None && Owner.IsA('NitroVehicle') && Other.IsA('NitroVehicle') && !NitroVehicle(Other).bShielded && !NitroVehicle(Other).bZapped && ( !Level.Game.bTeamGame || (NitroVehicle(Owner).GetTeamNum() != NitroVehicle(Other).GetTeamNum()) ))
  				NitroVehicle(Owner).RegenNitro(NitroConsumption);
  			
  			Other.TakeDamage(Damage, Instigator, HitLocation, Momentum*X, DamageType);
  		}
  		
      HitNormal = vect(0,0,0);
    }
	}
	else
  {
    HitLocation = End;
    HitNormal = Vect(0,0,0);
  }

  HitCount++;
  LastHitLocation = HitLocation;
  SpawnHitEffects(Other, HitLocation, HitNormal);
  bFiredThisTime = true;
}

simulated function OwnerEffects()
{
	local NitroVehicle ScorpOwner;
	
	//only do effects when nitro is good
	if (Owner != None && Owner.IsA('NitroVehicle'))
  {
  	ScorpOwner = NitroVehicle(Owner);
  	
  	if (ScorpOwner.NitroCharge < NitroConsumption )
  		return;
  }
  else
  	return;
	
  Super.OwnerEffects();
}

defaultProperties
{
	NitroConsumption=50
	ChargingSound=Sound'NitroVehicles_rc.EMPAim'
	ReleaseSound=Sound'NitroVehicles_rc.EMPFire'
	FireSoundClass=None
	MaxHoldTime=1.5
	SoundPitch=68
	TraceRange=20000
	SoundRadius=512
	bShowChargingBar=true
	
	TeamAimLaserClasses[0]=class'FX_EMP_AimLaser'
	TeamAimLaserClasses[1]=class'FX_EMP_AimLaserBlue'
}