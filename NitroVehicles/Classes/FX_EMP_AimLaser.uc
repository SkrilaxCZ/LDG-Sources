class FX_EMP_AimLaser extends FX_Turret_IonCannon_LaserBeam;

var	NitroRVEMPGun	WeaponOwner;

replication
{
	unreliable if ( Role == ROLE_Authority && bNetInitial && bNetOwner )
		WeaponOwner;
}

simulated function SetWeaponOwner()
{
	WeaponOwner = NitroRVEMPGun(Owner);
}

simulated function UpdateBeamLocation()
{
	if ( WeaponOwner != None )
		WeaponOwner.UpdateLaserBeamLocation(StartLocation, EndLocation);
}

simulated function UpdateLaserBeamFX( float DeltaTime )
{
	local float		Dist;

	Dist = VSize( EndLocation - StartLocation );
	BeamEmitter(Emitters[0]).BeamDistanceRange.Min = Dist;
	BeamEmitter(Emitters[0]).BeamDistanceRange.Max = Dist;

	BeamEmitter(Emitters[0]).StartSizeRange.X.Min = BeamSize * 30.f;
	BeamEmitter(Emitters[0]).StartSizeRange.X.Max = BeamSize * 35.f;
}

defaultproperties
{
	BeamSize=0.3
	
	Begin Object Class=BeamEmitter Name=BeamEmitter2
		BeamDistanceRange=(Min=512.000000,Max=512.000000)
		DetermineEndPointBy=PTEP_Distance
		RotatingSheets=3
		LowFrequencyPoints=2
		HighFrequencyPoints=2
		CoordinateSystem=PTCS_Relative
		UseColorScale=True
		AlphaTest=False
		ColorScale(0)=(Color=(B=16,G=16,R=220))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=16,G=16,R=180))
		Opacity=0.500000
		MaxParticles=1
		StartSizeRange=(X=(Min=30.000000,Max=35.000000))
		InitialParticlesPerSecond=2000.000000
		AutomaticInitialSpawning=False
		Texture=Texture'EpicParticles.Beams.DanGradient'
		SecondsBeforeInactive=0
		LifetimeRange=(Min=0.080000,Max=0.160000)
		StartVelocityRange=(X=(Min=0.001000,Max=0.001000))
	Name="BeamEmitter2"
	End Object
	Emitters(0)=BeamEmitter'BeamEmitter2'
}