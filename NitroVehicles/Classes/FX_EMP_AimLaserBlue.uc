class FX_EMP_AimLaserBlue extends FX_EMP_AimLaser;

defaultproperties
{	
	Begin Object Class=BeamEmitter Name=BeamEmitter2
		BeamDistanceRange=(Min=512.000000,Max=512.000000)
		DetermineEndPointBy=PTEP_Distance
		RotatingSheets=3
		LowFrequencyPoints=2
		HighFrequencyPoints=2
		CoordinateSystem=PTCS_Relative
		UseColorScale=True
		AlphaTest=False
		ColorScale(0)=(Color=(B=220,G=16,R=16))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=180,G=16,R=16))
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