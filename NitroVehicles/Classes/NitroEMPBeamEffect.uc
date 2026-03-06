class NitroEMPBeamEffect extends Emitter;

defaultproperties
{
	Begin Object Class=BeamEmitter Name=BeamEmitter4
		BeamDistanceRange=(Min=512.000000,Max=512.000000)
		DetermineEndPointBy=PTEP_Distance
		RotatingSheets=3
		LowFrequencyPoints=2
		HighFrequencyPoints=2
		BranchProbability=(Max=1.000000)
		BranchSpawnAmountRange=(Max=2.000000)
		UseColorScale=True
		ColorScale(0)=(Color=(B=128,G=128,R=128))
		ColorScale(1)=(RelativeTime=0.800000,Color=(B=255,G=255,R=255,A=128))
		ColorScale(2)=(RelativeTime=1.000000)
		MaxParticles=1
		RespawnDeadParticles=False
		AlphaTest=False
		UseRotationFrom=PTRS_Actor
		UseSizeScale=True
		UseRegularSizeScale=False
		SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=0.500000)
		StartSizeRange=(X=(Min=75.000000,Max=75.000000),Y=(Min=30.000000,Max=30.000000))
		InitialParticlesPerSecond=5000.000000
		AutomaticInitialSpawning=False
		Texture=Texture'TurretParticles.Beams.TurretBeam5'
		LifetimeRange=(Min=0.150000,Max=0.150000)
		StartVelocityRange=(X=(Min=500.000000,Max=500.000000))
	End Object
	Emitters(0)=BeamEmitter'BeamEmitter4'
	
	Begin Object Class=BeamEmitter Name=BeamEmitter5
		BeamDistanceRange=(Min=512.000000,Max=512.000000)
		DetermineEndPointBy=PTEP_Distance
		RotatingSheets=3
		LowFrequencyPoints=2
		HighFrequencyPoints=2
		BranchProbability=(Max=1.000000)
		BranchSpawnAmountRange=(Max=2.000000)
		UseColorScale=True
		ColorScale(0)=(Color=(B=255,G=255,R=255))
		ColorScale(1)=(RelativeTime=0.800000,Color=(B=255,G=255,R=255))
		ColorScale(2)=(RelativeTime=1.000000)
		Opacity=0.800000
		MaxParticles=1
		RespawnDeadParticles=False
		AlphaTest=False
		UseRotationFrom=PTRS_Actor
		UseSizeScale=True
		UseRegularSizeScale=False
		SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=1.000000)
		StartSizeRange=(X=(Min=150.000000,Max=150.000000),Y=(Min=30.000000,Max=30.000000))
		InitialParticlesPerSecond=5000.000000
		AutomaticInitialSpawning=False
		Texture=Texture'EpicParticles.Flares.SoftFlare'
		LifetimeRange=(Min=0.500000,Max=0.500000)
		StartVelocityRange=(X=(Min=1000.000000,Max=1000.000000))
	End Object
	Emitters(1)=BeamEmitter'BeamEmitter5'
	
	AutoDestroy=true
	bNoDelete=false
	RemoteRole=ROLE_None
}
