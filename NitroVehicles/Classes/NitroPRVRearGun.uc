class NitroPRVRearGun extends ONSPRVRearGun;

var class<Emitter>							TeamFlashEmitterClasses[2];
var Emitter											TeamFlashEmitters[2];

var class<ONSChargeBeamEffect> 	TeamBeamEffectClasses[2];

simulated function SetTeam(byte T)
{	
	Super.SetTeam(T);	
	SetFlashEmitter(T);
}

simulated function SetFlashEmitter(byte T)
{	
	//jic
	if (FlashEmitter != None)
	{
		FlashEmitter.Reset();
		FlashEmitter.Trigger(self, Instigator);
	}
	
	if (T < 2)
	{
		if (TeamFlashEmitters[T] != None)
			FlashEmitter = TeamFlashEmitters[T];
	}
	else
	{
		if (TeamFlashEmitters[0] != None)
			FlashEmitter = TeamFlashEmitters[0];
	}
}

function SpawnBeamEffect(Vector Start, Rotator Dir, Vector HitLocation, Vector HitNormal, int ReflectNum)
{
	local ONSChargeBeamEffect Beam;

	if (ReflectNum == 0)
		Start = WeaponFireLocation;

	if (Team < 2)
		Beam = spawn(TeamBeamEffectClasses[Team],,, Start, Dir);
	else
		Beam = spawn(TeamBeamEffectClasses[0],,, Start, Dir);

	Beam.SetDrawScale(DamageScale);
	Beam.HitLocation = HitLocation;

	if (Level.NetMode != NM_DedicatedServer)
		Beam.SetupBeam();
}

simulated function InitEffects()
{
	local int i;
	
	if (Level.NetMode == NM_DedicatedServer)
		return;

	for (i = 0; i < 2; i++)
	{
	  if ( (TeamFlashEmitterClasses[i] != None) && (TeamFlashEmitters[i] == None) )
	  {
			TeamFlashEmitters[i] = Spawn(TeamFlashEmitterClasses[i]);
			TeamFlashEmitters[i].SetDrawScale(DrawScale);
			if (WeaponFireAttachmentBone == '')
			  TeamFlashEmitters[i].SetBase(self);
			else
			  AttachToBone(TeamFlashEmitters[i], WeaponFireAttachmentBone);
			
			TeamFlashEmitters[i].SetRelativeLocation(WeaponFireOffset * vect(1,0,0));	
	  }
	  
	  if (TeamFlashEmitters[i] != None)
	  	TeamFlashEmitters[i].Trigger(self, Instigator);
	}

  if (AmbientEffectEmitterClass != none && AmbientEffectEmitter == None)
  {
		AmbientEffectEmitter = spawn(AmbientEffectEmitterClass, self,, WeaponFireLocation, WeaponFireRotation);
		if (WeaponFireAttachmentBone == '')
		  AmbientEffectEmitter.SetBase(self);
		else
		  AttachToBone(AmbientEffectEmitter, WeaponFireAttachmentBone);
		
		AmbientEffectEmitter.SetRelativeLocation(WeaponFireOffset * vect(1,0,0));
  }	
  
  SetFlashEmitter(Team);
}

simulated function DestroyEffects()
{
	local int i;
	
	for (i = 0; i < 2; i++)
	{
		if (TeamFlashEmitters[i] != None)
			TeamFlashEmitters[i].Destroy();
	}
	
	if (EffectEmitter != None)
		EffectEmitter.Destroy();
	if (AmbientEffectEmitter != None)
		AmbientEffectEmitter.Destroy();
}

defaultproperties
{
	TeamFlashEmitterClasses[0]=class'NitroPRVRearGunChargeRed'
	TeamFlashEmitterClasses[1]=class'NitroPRVRearGunChargeBlue'
	TeamBeamEffectClasses[0]=class'NitroChargeBeamEffectRed'
	TeamBeamEffectClasses[1]=class'NitroChargeBeamEffectBlue'
	
	BeamEffectClass=None
	FlashEmitterClass=None
}