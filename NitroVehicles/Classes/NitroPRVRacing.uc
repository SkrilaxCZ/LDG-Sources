class NitroPRVRacing extends NitroPRV;

function ServerChangeDriverPosition(byte F)
{
	//nope, guns are there just to be pretty
}

defaultproperties
{
	VehiclePositionString="in a RacingBender"
	VehicleNameString="RacingBender"
	PlateFallbackName="RACE"
	
	RanOverDamageType=class'DamTypeNitroPRVRacingRoadkill'
	CrushedDamageType=class'DamTypeNitroPRVRacingPancake'
	
	
	RedSkin=FinalBlend'HYBRID.HybridBenderRedFB'
	BlueSkin=FinalBlend'HYBRID.HybridBenderBlueFB'
	
	PassengerWeapons(0)=(WeaponPawnClass=Class'NitroPRVRacingSideGunPawn',WeaponBone="Dummy01")
	PassengerWeapons(1)=(WeaponPawnClass=Class'NitroPRVRacingRearGunPawn',WeaponBone="Dummy02")
			
	Health=800
	HealthMax=800
	
	ChangeUpPoint=2500
	EngineRPMSoundRange=11000
	
	bCanShield=False
	bCanRepair=True
	RepairsLeft=5
	ShieldsLeft=0
		
	NormalTorqueCurve=(Points=((InVal=0,OutVal=7.5),(InVal=200,OutVal=11.0),(InVal=1500,OutVal=16.5),(InVal=3500,OutVal=5.0),(InVal=4500,OutVal=2.1),(InVal=6000,OutVal=0.0),(InVal=7500,OutVal=0.0)))
	NitroTorqueCurve=(Points=((InVal=0,OutVal=11.5),(InVal=200,OutVal=18.0),(InVal=1500,OutVal=27.0),(InVal=3500,OutVal=22.0),(InVal=4500,OutVal=20.0),(InVal=6000,OutVal=14.0),(InVal=7500,OutVal=0.0)))
	
	FrictionCurve=(Points=((InVal=-1,OutVal=0.3,InVal=0,OutVal=0.3),(InVal=0.2,OutVal=0.6),(InVal=0.6,OutVal=0.8),(InVal=10000000000.0,OutVal=0.8)))
}