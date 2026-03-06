class NitroEMPMuzzleFlash extends Emitter;

defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter17
		UseDirectionAs=PTDU_Normal
		ProjectionNormal=(X=1.000000,Z=0.000000)
		UseColorScale=True
		ColorScale(0)=(Color=(B=255,G=255,R=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=192,G=192,R=192))
		MaxParticles=2
		RespawnDeadParticles=False
		UseRotationFrom=PTRS_Actor
		SpinParticles=True
		StartSpinRange=(X=(Max=1.000000))
		UseSizeScale=True
		UseRegularSizeScale=False
		SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=1.000000)
		StartSizeRange=(X=(Min=150.000000,Max=200.000000))
		UniformSize=True
		InitialParticlesPerSecond=20.000000
		AutomaticInitialSpawning=False
		Texture=Texture'AW-2004Particles.Weapons.PlasmaStar2'
		LifetimeRange=(Min=0.200000,Max=0.200000)
	End Object
	Emitters(0)=SpriteEmitter'SpriteEmitter17'
    
  AutoDestroy=true
  bNoDelete=false
  RemoteRole=ROLE_None
}
