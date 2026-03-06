class NitroRVTrial extends NitroRVGunlessB;

//Does not eject
function EjectDriver()
{
	//no way
	bEjectDriver = false;
}

simulated function PostNetBeginPlay()
{
	local LDGVehicleTrialsMutator T;
	
	Super.PostNetBeginPlay();
	
	foreach DynamicActors(class'LDGVehicleTrialsMutator', T)
	{
		T.CheckVehicleCollision(self);
		break;
	}
}

static function StaticPrecache(LevelInfo L)
{
	L.AddPrecacheMaterial(Material'NitroVehicles_trial_rc.TRIALSCORPION.TrialSkinRedFB');
  L.AddPrecacheMaterial(Material'NitroVehicles_trial_rc.TRIALSCORPION.TrialSkinBlueFB');
	L.AddPrecacheMaterial(Material'NitroVehicles_trial_rc.TRIALSCORPION.TrialOtherSkin');
	L.AddPrecacheMaterial(Material'NitroVehicles_trial_rc.TRIALSCORPION.TrialWheelSkin');
	L.AddPrecacheMaterial(Material'NitroVehicles_trial_rc.skin.Invisible');
	
	Super.StaticPrecache(L);
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Material'NitroVehicles_trial_rc.TRIALSCORPION.TrialSkinRedFB');
  Level.AddPrecacheMaterial(Material'NitroVehicles_trial_rc.TRIALSCORPION.TrialSkinBlueFB');
	Level.AddPrecacheMaterial(Material'NitroVehicles_trial_rc.TRIALSCORPION.TrialOtherSkin');
	Level.AddPrecacheMaterial(Material'NitroVehicles_trial_rc.TRIALSCORPION.TrialWheelSkin');
	Level.AddPrecacheMaterial(Material'NitroVehicles_trial_rc.skin.Invisible');
	
	Super.UpdatePrecacheMaterials();
}

function VehicleFire(bool bWasAltFire)
{
	if (bWasAltFire)
		ServerPlayHorn(1);
	else
		ServerPlayHorn(0);
}

function VehicleCeaseFire(bool bWasAltFire)
{
}

simulated function TickActive(float DT)
{	
	Super(NitroWheeledVehicle).TickActive(DT);
}

defaultproperties
{
	Health=1000
	HealthMax=1000
	
	bLeftArmBroke=true
	bRightArmBroke=true
	bClientLeftArmBroke=true
	bClientRightArmBroke=true
	
	bGhostOtherDrivers=true
	VehicleNameString="Trial NitroScorpion"
	VehiclePositionString="in a Trial NitroScorpion"
	
	bAllowFastJump=false
	
	GhostRedSkin=FinalBlend'NitroVehicles_trial_rc.TRIALSCORPION.TrialSkinRedFB'
	GhostBlueSkin=FinalBlend'NitroVehicles_trial_rc.TRIALSCORPION.TrialSkinBlueFB'
		
	RanOverDamageType=class'DamTypeNitroRVTrialRoadkill'
	CrushedDamageType=class'DamTypeNitroRVTrialPancake'
	
	VehicleNotes[1]="Trial Scorpions do not collide with other Scorpions."
	
	Skins[0]=FinalBlend'NitroVehicles_rc.SCORPION.NewSkinRedFB'
	Skins[1]=Texture'VMVehicles-TX.NEWprvGroup.newPRVnoColor'
	Skins[2]=Texture'NitroVehicles_trial_rc.skin.Invisible'
	Skins[3]=Shader'VMVehicles-TX.RVGroup.RVChassisFinalRED'
	
	GhostSkins[0]=FinalBlend'NitroVehicles_trial_rc.TRIALSCORPION.TrialSkinRedFB'
	GhostSkins[1]=FinalBlend'NitroVehicles_trial_rc.TRIALSCORPION.TrialOtherSkin'
	GhostSkins[2]=Texture'NitroVehicles_trial_rc.skin.Invisible'
	GhostSkins[3]=FinalBlend'NitroVehicles_trial_rc.TRIALSCORPION.TrialWheelSkin'
	
	ChangeUpPoint=2200
	NitroMinVelToCharge=600
}