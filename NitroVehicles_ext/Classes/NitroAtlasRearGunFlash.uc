class NitroAtlasRearGunFlash extends Emitter;

defaultproperties
{
	Begin Object Class=SpriteEmitter Name=SpriteEmitter4
		CoordinateSystem=PTCS_Relative
		UseColorScale=True
		RespawnDeadParticles=False
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=50,G=50,R=50))
		ColorScale(1)=(RelativeTime=0.30,Color=(B=20,G=255,R=20))
		ColorScale(2)=(RelativeTime=0.50,Color=(B=100,G=255,R=100,A=255))
		ColorScale(3)=(RelativeTime=0.85,Color=(B=100,G=255,R=100))
		ColorScale(4)=(RelativeTime=1.00)
		MaxParticles=2
		StartLocationOffset=(Y=12.00)
		StartLocationShape=PTLS_Sphere
		SpinsPerSecondRange=(X=(Max=1.00))
		StartSpinRange=(X=(Max=1.00))
		SizeScale(0)=(RelativeSize=0.20)
		SizeScale(1)=(RelativeTime=0.50,RelativeSize=1.50)
		SizeScale(2)=(RelativeTime=1.00,RelativeSize=1.50)
		StartSizeRange=(X=(Min=20.00,Max=20.00))
		InitialParticlesPerSecond=500.00
		DrawStyle=PTDS_Brighten
		Texture=AW-2004Particles.Weapons.PlasmaStar
		LifetimeRange=(Min=3.00,Max=3.00)
	End Object
	Emitters(0)=SpriteEmitter'SpriteEmitter4'
	
	Begin Object Class=SpriteEmitter Name=SpriteEmitter5
		UseColorScale=True
		RespawnDeadParticles=False
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		CoordinateSystem=PTCS_Relative
		AutomaticInitialSpawning=False
		ColorScale(1)=(RelativeTime=0.50,Color=(B=100,G=225,R=100))
		ColorScale(2)=(RelativeTime=0.80,Color=(B=100,G=255,R=100))
		ColorScale(3)=(RelativeTime=1.00)
		MaxParticles=8
		StartLocationOffset=(Y=12.00)
		SpinsPerSecondRange=(X=(Max=0.50))
		StartSpinRange=(X=(Max=1.00))
		SizeScale(0)=(RelativeSize=1.00)
		SizeScale(1)=(RelativeTime=1.00)
		StartSizeRange=(X=(Min=50.00,Max=50.00))
		InitialParticlesPerSecond=8.00
		Texture=AW-2004Particles.Energy.BurnFlare
		LifetimeRange=(Min=1.00,Max=1.00)
	End Object
	Emitters(1)=SpriteEmitter'SpriteEmitter5'
	
	Begin Object Class=SpriteEmitter Name=SpriteEmitter8
		UseColorScale=True
		SpinParticles=True
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=64,G=255,R=64))
		ColorScale(1)=(RelativeTime=0.20,Color=(B=100,G=225,R=100))
		ColorScale(2)=(RelativeTime=1.00,Color=(B=100,G=255,R=100))
		CoordinateSystem=PTCS_Relative
		MaxParticles=2
		StartLocationOffset=(Y=12.00)
		StartSpinRange=(X=(Max=1.00))
		SizeScale(0)=(RelativeSize=0.50)
		SizeScale(1)=(RelativeTime=0.25,RelativeSize=1.00)
		SizeScale(2)=(RelativeTime=1.00,RelativeSize=1.00)
		StartSizeRange=(X=(Min=15.00,Max=20.00))
		InitialParticlesPerSecond=2000.00
		DrawStyle=PTDS_Brighten
		Texture=AW-2004Particles.Weapons.PlasmaFlare
		LifetimeRange=(Min=0.05,Max=0.05)
	End Object
	Emitters(2)=SpriteEmitter'SpriteEmitter8'
	
	Begin Object Class=SpriteEmitter Name=SpriteEmitter9
		UseColorScale=True
		SpinParticles=True
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=64,G=255,R=64))
		ColorScale(1)=(RelativeTime=0.20,Color=(B=100,G=225,R=100))
		ColorScale(2)=(RelativeTime=1.00,Color=(B=100,G=255,R=100))
		CoordinateSystem=PTCS_Relative
		MaxParticles=3
		StartLocationOffset=(Y=12.00)
		StartSpinRange=(X=(Max=1.00))
		SizeScale(0)=(RelativeSize=0.50)
		SizeScale(1)=(RelativeTime=0.25,RelativeSize=1.00)
		SizeScale(2)=(RelativeTime=1.00,RelativeSize=1.00)
		StartSizeRange=(X=(Min=10.00,Max=10.00))
		InitialParticlesPerSecond=2000.00
		DrawStyle=PTDS_Brighten
		Texture=AW-2004Particles.Weapons.PlasmaFlare
		LifetimeRange=(Min=0.20,Max=0.20)
	End Object
	Emitters(3)=SpriteEmitter'SpriteEmitter9'
		
	Begin Object Class=SpriteEmitter Name=SpriteEmitter0
		CoordinateSystem=PTCS_Relative
		UseColorScale=True
		RespawnDeadParticles=False
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=50,G=50,R=50))
		ColorScale(1)=(RelativeTime=0.30,Color=(B=20,G=255,R=20))
		ColorScale(2)=(RelativeTime=0.50,Color=(B=100,G=255,R=100,A=255))
		ColorScale(3)=(RelativeTime=0.85,Color=(B=100,G=255,R=100))
		ColorScale(4)=(RelativeTime=1.00)
		MaxParticles=2
		StartLocationOffset=(Y=-12.00)
		StartLocationShape=PTLS_Sphere
		SpinsPerSecondRange=(X=(Max=1.00))
		StartSpinRange=(X=(Max=1.00))
		SizeScale(0)=(RelativeSize=0.20)
		SizeScale(1)=(RelativeTime=0.50,RelativeSize=1.50)
		SizeScale(2)=(RelativeTime=1.00,RelativeSize=1.50)
		StartSizeRange=(X=(Min=20.00,Max=20.00))
		InitialParticlesPerSecond=500.00
		DrawStyle=PTDS_Brighten
		Texture=AW-2004Particles.Weapons.PlasmaStar
		LifetimeRange=(Min=3.00,Max=3.00)
	End Object
	Emitters(4)=SpriteEmitter'SpriteEmitter0'
	
	Begin Object Class=SpriteEmitter Name=SpriteEmitter1
		UseColorScale=True
		RespawnDeadParticles=False
		CoordinateSystem=PTCS_Relative
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(1)=(RelativeTime=0.50,Color=(B=100,G=225,R=100))
		ColorScale(2)=(RelativeTime=0.80,Color=(B=100,G=255,R=100))
		ColorScale(3)=(RelativeTime=1.00)
		MaxParticles=8
		StartLocationOffset=(Y=-12.00)
		SpinsPerSecondRange=(X=(Max=0.50))
		StartSpinRange=(X=(Max=1.00))
		SizeScale(0)=(RelativeSize=1.00)
		SizeScale(1)=(RelativeTime=1.00)
		StartSizeRange=(X=(Min=50.00,Max=50.00))
		InitialParticlesPerSecond=8.00
		Texture=AW-2004Particles.Energy.BurnFlare
		LifetimeRange=(Min=1.00,Max=1.00)
	End Object
	Emitters(5)=SpriteEmitter'SpriteEmitter1'
	
	Begin Object Class=SpriteEmitter Name=SpriteEmitter3
		UseColorScale=True
		SpinParticles=True
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=64,G=255,R=64))
		ColorScale(1)=(RelativeTime=0.20,Color=(B=100,G=255,R=100))
		ColorScale(2)=(RelativeTime=1.00,Color=(B=100,G=255,R=100))
		CoordinateSystem=PTCS_Relative
		MaxParticles=2
		StartLocationOffset=(Y=-12.00)
		StartSpinRange=(X=(Max=1.00))
		SizeScale(0)=(RelativeSize=0.50)
		SizeScale(1)=(RelativeTime=0.25,RelativeSize=1.00)
		SizeScale(2)=(RelativeTime=1.00,RelativeSize=1.00)
		StartSizeRange=(X=(Min=15.00,Max=20.00))
		InitialParticlesPerSecond=2000.00
		DrawStyle=PTDS_Brighten
		Texture=AW-2004Particles.Weapons.PlasmaFlare
		LifetimeRange=(Min=0.10,Max=0.10)
	End Object
	Emitters(6)=SpriteEmitter'SpriteEmitter3'
	
	Begin Object Class=SpriteEmitter Name=SpriteEmitter7
		UseColorScale=True
		SpinParticles=True
		UniformSize=True
		AutomaticInitialSpawning=False
		ColorScale(0)=(Color=(B=64,G=255,R=64))
		ColorScale(1)=(RelativeTime=0.20,Color=(B=100,G=255,R=100))
		ColorScale(2)=(RelativeTime=1.00,Color=(B=100,G=255,R=100))
		CoordinateSystem=PTCS_Relative
		MaxParticles=3
		StartLocationOffset=(Y=-12.00)
		StartSpinRange=(X=(Max=1.00))
		SizeScale(0)=(RelativeSize=0.50)
		SizeScale(1)=(RelativeTime=0.25,RelativeSize=1.00)
		SizeScale(2)=(RelativeTime=1.00,RelativeSize=1.00)
		StartSizeRange=(X=(Min=10.00,Max=10.00))
		InitialParticlesPerSecond=2000.00
		DrawStyle=PTDS_Brighten
		Texture=AW-2004Particles.Weapons.PlasmaFlare
		LifetimeRange=(Min=0.10,Max=0.10)
	End Object
	Emitters(7)=SpriteEmitter'SpriteEmitter7'
	
	RemoteRole=ROLE_None
	bNoDelete=false
}
