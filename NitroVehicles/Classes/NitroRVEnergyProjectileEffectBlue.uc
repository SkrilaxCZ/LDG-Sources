class NitroRVEnergyProjectileEffectBlue extends NitroRVEnergyProjectileEffect;

defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter3B
		ProjectionNormal=(X=1.000000,Z=0.000000)
		UseColorScale=True
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=255,G=64))
		ColorScale(1)=(RelativeTime=0.800000,Color=(B=255,G=64))
		ColorScale(2)=(RelativeTime=1.000000)
		Opacity=0.800000
		CoordinateSystem=PTCS_Relative
		MaxParticles=1
		StartLocationOffset=(X=-2.000000)
		UseRotationFrom=PTRS_Actor
		StartSpinRange=(X=(Max=1.000000))
		SizeScale(0)=(RelativeSize=0.500000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=200.000000,Max=250.000000))
		InitialParticlesPerSecond=500.000000
		Texture=Texture'AW-2004Particles.Weapons.PlasmaStar'
		LifetimeRange=(Min=0.200000,Max=0.200000)
	End Object
	Emitters(2)=SpriteEmitter'SpriteEmitter3B'
}