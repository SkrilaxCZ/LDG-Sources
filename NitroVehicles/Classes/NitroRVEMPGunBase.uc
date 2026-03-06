class NitroRVEMPGunBase extends ONSWeapon;

var class<NitroEMPBeamEffect> BeamEffectClass;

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
      
      if (Owner != None && Owner.IsA('NitroVehicle') && (Other.IsA('ONSVehicle') && !Other.IsA('NitroVehicle')) && ( !Level.Game.bTeamGame || (NitroVehicle(Owner).GetTeamNum() != ONSVehicle(Other).GetTeamNum()) ))
  		{
  			if (!NitroVehicle(Owner).IsONSVehicleEMPed(ONSVehicle(Other)))
  			{
	  			E = Spawn(class'EMP_NormVehicle');
	  			E.Register(NitroVehicle(Owner).NVClient);
	  			E.DisableTarget(ONSVehicle(Other));
	  		}
  		}
  		else
     		Other.TakeDamage(Damage, Instigator, HitLocation, Momentum*X, DamageType);
     		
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
}

state InstantFireMode
{
	simulated function SpawnHitEffects(actor HitActor, vector HitLocation, vector HitNormal)
	{
		local NitroEMPBeamEffect Beam;
		local Rotator HitRotation;

		if (Level.NetMode != NM_DedicatedServer)
		{
			if (Role < ROLE_Authority)
				CalcWeaponFire();

			Beam = Spawn(BeamEffectClass,,, WeaponFireLocation, rotator(HitLocation - WeaponFireLocation));
			BeamEmitter(Beam.Emitters[0]).BeamDistanceRange.Min = VSize(WeaponFireLocation - HitLocation);
			BeamEmitter(Beam.Emitters[0]).BeamDistanceRange.Max = VSize(WeaponFireLocation - HitLocation);
			BeamEmitter(Beam.Emitters[1]).BeamDistanceRange.Min = VSize(WeaponFireLocation - HitLocation);
			BeamEmitter(Beam.Emitters[1]).BeamDistanceRange.Max = VSize(WeaponFireLocation - HitLocation);
			
			HitRotation = rotator(HitNormal);
			
			Spawn(class'ShockImpactFlare',,, HitLocation, HitRotation);
			Spawn(class'ShockExplosionCore',,, HitLocation+HitNormal*8, HitRotation);
		}
	}
}

defaultProperties
{
	DamageMin=200
  DamageMax=200
	DamageType=class'DamTypeNitroRVEMP'
	Mesh=Mesh'ONSWeapons-A.RVnewGun'
	RedSkin=FinalBlend'SCORPION.NewSkinGunRedFB'
	BlueSkin=FinalBlend'SCORPION.NewSkinGunBlueFB'
	EffectEmitterClass=class'NitroEMPMuzzleFlash'
	BeamEffectClass=class'NitroEMPBeamEffect'
	YawBone=rvGUNTurret
	YawStartConstraint=0
	YawEndConstraint=65535
	PitchBone=rvGUNbody
	PitchUpLimit=5000
	PitchDownLimit=60000
	FireInterval=2.0
	FireSoundClass=Sound'NitroVehicles_rc.EMPFire'
	bInstantFire=True
	WeaponFireAttachmentBone=rvFirePoint
	bAimable=True
	AIInfo(0)=(bInstantHit=true,RefireRate=2.0,bFireOnRelease=true)
	bDoOffsetTrace=true
	TraceRange=20000
	bInstantRotation=True
	RotationsPerSecond=10.00
	DrawScale=1.00
	RelativeLocation=(X=3.00,Y=-5.00,Z=0.00)
}