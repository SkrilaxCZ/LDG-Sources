class NitroAtlasDeath extends Emitter;

#exec OBJ LOAD FILE="..\StaticMeshes\ee_atlas_msh.usx"

defaultproperties
{
	Begin Object class=SpriteEmitter Name=SpriteEmitter20
		UseColorScale=true
		RespawnDeadParticles=false
		UseSizeScale=true
		UseRegularSizeScale=false
		UniformSize=true
		AutomaticInitialSpawning=false
		UseRandomSubdivision=true
		ColorScale(0)=(Color=(A=255))
		ColorScale(1)=(RelativeTime=0.4,Color=(A=255))
		ColorScale(2)=(RelativeTime=1.0)
		MaxParticles=6
		DetailMode=DM_High
		StartLocationRange=(X=(Min=-100.0,Max=100.0),Y=(Min=-50.0,Max=50.0),Z=(Min=-64.0,Max=64.0))
		AddLocationFromOtherEmitter=1
		StartLocationShape=PTLS_Sphere
		UseRotationFrom=PTRS_Actor
		SizeScale(0)=(RelativeSize=0.5)
		SizeScale(1)=(RelativeTime=1.0,RelativeSize=1.0)
		InitialParticlesPerSecond=500.0
		DrawStyle=PTDS_AlphaBlend
		Texture=Texture'ExplosionTex.Framed.SmokeReOrdered'
		TextureUSubdivisions=4
		TextureVSubdivisions=4
		LifetimeRange=(Min=0.6,Max=0.8)
		InitialDelayRange=(Min=0.1,Max=0.1)
		AddVelocityFromOtherEmitter=1
	End Object
	Emitters(0)=SpriteEmitter'SpriteEmitter20'
	
	Begin Object class=SpriteEmitter Name=SpriteEmitter15
		RespawnDeadParticles=false
		SpinParticles=true
		UseSizeScale=true
		UseRegularSizeScale=false
		UniformSize=true
		AutomaticInitialSpawning=false
		BlendBetweenSubdivisions=true
		MaxParticles=20
		StartLocationRange=(X=(Min=-100.0,Max=100.0),Y=(Min=-50.0,Max=50.0),Z=(Min=-32.0,Max=32.0))
		UseRotationFrom=PTRS_Actor
		StartSpinRange=(X=(Max=1.0))
		SizeScale(0)=(RelativeSize=0.2)
		SizeScale(1)=(RelativeTime=1.0,RelativeSize=1.0)
		InitialParticlesPerSecond=100.0
		Texture=Texture'ExplosionTex.Framed.exp1_frames'
		TextureUSubdivisions=2
		TextureVSubdivisions=4
		LifetimeRange=(Min=0.4,Max=0.6)
		StartVelocityRadialRange=(Min=-50.0,Max=-100.0)
		GetVelocityDirectionFrom=PTVD_AddRadial
	End Object
	Emitters(1)=SpriteEmitter'SpriteEmitter15'
	
	Begin Object class=MeshEmitter Name=MeshEmitter17
		StaticMesh=StaticMesh'AtlasB1.Atlas.atlas-wreck_wheel'
		RespawnDeadParticles=false
		SpinParticles=true
		AutomaticInitialSpawning=false
		Acceleration=(Z=-600.0)
		MaxParticles=1
		DetailMode=DM_High
		StartLocationOffset=(X=-64.0,Z=48.0)
		UseRotationFrom=PTRS_Actor
		SpinCCWorCW=(Y=0.0)
		SpinsPerSecondRange=(Y=(Min=1.0,Max=2.0))
		InitialParticlesPerSecond=5000.0
		LifetimeRange=(Min=1.5,Max=2.0)
		StartVelocityRange=(X=(Min=-100.0,Max=-200.0),Z=(Min=500.0,Max=800.0))
	End Object
	Emitters(2)=MeshEmitter'MeshEmitter17'
	
	Begin Object class=MeshEmitter Name=MeshEmitter18
		StaticMesh=StaticMesh'AtlasB1.Atlas.atlas-wreck_grid'
		RespawnDeadParticles=false
		SpinParticles=true
		AutomaticInitialSpawning=false
		Acceleration=(Z=-500.0)
		MaxParticles=1
		DetailMode=DM_High
		StartLocationOffset=(Y=-20.0,Z=16.0)
		UseRotationFrom=PTRS_Actor
		SpinCCWorCW=(Z=1.0)
		SpinsPerSecondRange=(Y=(Max=0.1),Z=(Min=1.0,Max=2.0))
		InitialParticlesPerSecond=5000.0
		LifetimeRange=(Min=1.0,Max=1.0)
		StartVelocityRange=(Y=(Min=-300.0,Max=-400.0),Z=(Min=400.0,Max=500.0))
	End Object
	Emitters(3)=MeshEmitter'MeshEmitter18'
	
	Begin Object class=MeshEmitter Name=MeshEmitter21
		StaticMesh=StaticMesh'AtlasB1.Atlas.atlas-wreck_door'
		RespawnDeadParticles=false
		SpinParticles=true
		AutomaticInitialSpawning=false
		Acceleration=(Z=-500.0)
		MaxParticles=1
		DetailMode=DM_High
		StartLocationOffset=(Y=20.0,Z=16.0)
		UseRotationFrom=PTRS_Actor
		SpinCCWorCW=(Z=0.0)
		SpinsPerSecondRange=(Y=(Max=0.1),Z=(Min=1.0,Max=2.0))
		StartSizeRange=(X=(Min=-1.0,Max=-1.0))
		InitialParticlesPerSecond=5000.0
		LifetimeRange=(Min=1.0,Max=1.0)
		StartVelocityRange=(Y=(Min=300.0,Max=400.0),Z=(Min=200.0,Max=300.0))
	End Object
	Emitters(4)=MeshEmitter'MeshEmitter21'
	
	Begin Object class=SpriteEmitter Name=SpriteEmitter28
		RespawnDeadParticles=false
		SpinParticles=true
		UseSizeScale=true
		UseRegularSizeScale=false
		UniformSize=true
		AutomaticInitialSpawning=false
		BlendBetweenSubdivisions=true
		ColorScale(0)=(Color=(A=255))
		ColorScale(1)=(RelativeTime=1.0)
		MaxParticles=5
		DetailMode=DM_SuperHigh
		AddLocationFromOtherEmitter=6
		StartLocationShape=PTLS_Sphere
		SphereRadiusRange=(Max=16.0)
		UseRotationFrom=PTRS_Actor
		StartSpinRange=(X=(Max=1.0))
		SizeScale(0)=(RelativeSize=0.2)
		SizeScale(1)=(RelativeTime=0.2,RelativeSize=1.0)
		SizeScale(2)=(RelativeTime=1.0,RelativeSize=1.5)
		StartSizeRange=(X=(Min=40.0,Max=60.0))
		InitialParticlesPerSecond=6.5
		Texture=Texture'ExplosionTex.Framed.exp1_frames'
		TextureUSubdivisions=2
		TextureVSubdivisions=4
		LifetimeRange=(Min=0.5,Max=0.5)
	End Object
	Emitters(5)=SpriteEmitter'SpriteEmitter28'
	
	Begin Object class=MeshEmitter Name=MeshEmitter22
		StaticMesh=StaticMesh'AtlasB1.Atlas.atlas-wreck_wheel'
		UseMeshBlendMode=false
		UseParticleColor=true
		UseCollision=true
		UseColorScale=true
		RespawnDeadParticles=false
		SpinParticles=true
		DampRotation=true
		AutomaticInitialSpawning=false
		Acceleration=(Z=-300.0)
		ExtentMultiplier=(X=0.5,Y=0.5,Z=0.5)
		DampingFactorRange=(X=(Min=0.4,Max=0.4),Y=(Min=0.4,Max=0.4),Z=(Min=0.3,Max=0.3))
		ColorScale(0)=(Color=(B=192,G=192,R=192,A=255))
		ColorScale(1)=(RelativeTime=0.85,Color=(B=128,G=128,R=128,A=255))
		ColorScale(2)=(RelativeTime=1.0,Color=(B=128,G=128,R=128))
		MaxParticles=1
		DetailMode=DM_High
		StartLocationOffset=(X=80.0,Y=64.0,Z=-32.0)
		UseRotationFrom=PTRS_Actor
		SpinsPerSecondRange=(X=(Max=0.3),Y=(Max=0.3),Z=(Max=0.3))
		StartSpinRange=(X=(Max=1.0))
		InitialParticlesPerSecond=500.0
		DrawStyle=PTDS_AlphaBlend
		LifetimeRange=(Min=2.0,Max=2.0)
		StartVelocityRange=(X=(Min=300.0,Max=500.0),Y=(Min=300.0,Max=500.0),Z=(Min=100.0,Max=100.0))
	End Object
	Emitters(6)=MeshEmitter'MeshEmitter22'
	
	Begin Object class=SpriteEmitter Name=SpriteEmitter30
		RespawnDeadParticles=false
		SpinParticles=true
		UseSizeScale=true
		UseRegularSizeScale=false
		UniformSize=true
		AutomaticInitialSpawning=false
		BlendBetweenSubdivisions=true
		MaxParticles=5
		DetailMode=DM_SuperHigh
		AddLocationFromOtherEmitter=8
		StartLocationShape=PTLS_Sphere
		SphereRadiusRange=(Max=16.0)
		UseRotationFrom=PTRS_Actor
		StartSpinRange=(X=(Max=1.0))
		SizeScale(0)=(RelativeSize=0.2)
		SizeScale(1)=(RelativeTime=0.2,RelativeSize=1.0)
		SizeScale(2)=(RelativeTime=1.0,RelativeSize=1.5)
		StartSizeRange=(X=(Min=40.0,Max=60.0))
		InitialParticlesPerSecond=6.5
		Texture=Texture'ExplosionTex.Framed.exp1_frames'
		TextureUSubdivisions=2
		TextureVSubdivisions=4
		LifetimeRange=(Min=0.5,Max=0.5)
	End Object
	Emitters(7)=SpriteEmitter'SpriteEmitter30'
	
	Begin Object class=MeshEmitter Name=MeshEmitter23
		StaticMesh=StaticMesh'AtlasB1.Atlas.atlas-wreck_wheel'
		UseMeshBlendMode=false
		UseParticleColor=true
		UseCollision=true
		UseColorScale=true
		RespawnDeadParticles=false
		SpinParticles=true
		DampRotation=true
		AutomaticInitialSpawning=false
		Acceleration=(Z=-300.0)
		ExtentMultiplier=(X=0.5,Y=0.5,Z=0.5)
		DampingFactorRange=(X=(Min=0.4,Max=0.4),Y=(Min=0.4,Max=0.4),Z=(Min=0.3,Max=0.3))
		ColorScale(0)=(Color=(B=192,G=192,R=192,A=255))
		ColorScale(1)=(RelativeTime=0.85,Color=(B=128,G=128,R=128,A=255))
		ColorScale(2)=(RelativeTime=1.0,Color=(B=128,G=128,R=128))
		MaxParticles=1
		DetailMode=DM_High
		StartLocationOffset=(X=80.0,Y=-64.0,Z=-32.0)
		UseRotationFrom=PTRS_Actor
		SpinsPerSecondRange=(X=(Max=0.3),Y=(Max=0.3),Z=(Max=0.3))
		StartSpinRange=(X=(Max=1.0))
		InitialParticlesPerSecond=500.0
		DrawStyle=PTDS_AlphaBlend
		LifetimeRange=(Min=2.0,Max=2.0)
		StartVelocityRange=(X=(Min=200.0,Max=300.0),Y=(Min=-300.0,Max=-500.0),Z=(Min=100.0,Max=100.0))
	End Object
	Emitters(8)=MeshEmitter'MeshEmitter23'
	
	Begin Object class=SpriteEmitter Name=SpriteEmitter31
		RespawnDeadParticles=false
		SpinParticles=true
		UseSizeScale=true
		UseRegularSizeScale=false
		UniformSize=true
		AutomaticInitialSpawning=false
		BlendBetweenSubdivisions=true
		MaxParticles=5
		DetailMode=DM_SuperHigh
		AddLocationFromOtherEmitter=10
		StartLocationShape=PTLS_Sphere
		SphereRadiusRange=(Max=16.0)
		UseRotationFrom=PTRS_Actor
		StartSpinRange=(X=(Max=1.0))
		SizeScale(0)=(RelativeSize=0.2)
		SizeScale(1)=(RelativeTime=0.2,RelativeSize=1.0)
		SizeScale(2)=(RelativeTime=1.0,RelativeSize=1.5)
		StartSizeRange=(X=(Min=40.0,Max=60.0))
		InitialParticlesPerSecond=6.5
		Texture=Texture'ExplosionTex.Framed.exp1_frames'
		TextureUSubdivisions=2
		TextureVSubdivisions=4
		LifetimeRange=(Min=0.5,Max=0.5)
	End Object
	Emitters(9)=SpriteEmitter'SpriteEmitter31'
	
	Begin Object class=MeshEmitter Name=MeshEmitter24
		StaticMesh=StaticMesh'AtlasB1.Atlas.atlas-wreck_wheel'
		UseCollision=true
		UseColorScale=true
		RespawnDeadParticles=false
		SpinParticles=true
		DampRotation=true
		AutomaticInitialSpawning=false
		Acceleration=(Z=-300.0)
		ExtentMultiplier=(X=0.5,Y=0.5,Z=0.5)
		DampingFactorRange=(X=(Min=0.4,Max=0.4),Y=(Min=0.4,Max=0.4),Z=(Min=0.3,Max=0.3))
		ColorScale(0)=(Color=(B=192,G=192,R=192,A=255))
		ColorScale(1)=(RelativeTime=0.85,Color=(B=128,G=128,R=128,A=255))
		ColorScale(2)=(RelativeTime=1.0,Color=(B=128,G=128,R=128))
		MaxParticles=1
		DetailMode=DM_High
		StartLocationOffset=(X=-80.0,Y=64.0,Z=-32.0)
		UseRotationFrom=PTRS_Actor
		SpinsPerSecondRange=(X=(Max=0.3),Y=(Max=0.3),Z=(Max=0.3))
		StartSpinRange=(X=(Max=1.0))
		InitialParticlesPerSecond=500.0
		DrawStyle=PTDS_AlphaBlend
		LifetimeRange=(Min=2.0,Max=2.0)
		StartVelocityRange=(X=(Min=-300.0,Max=-400.0),Y=(Min=300.0,Max=500.0),Z=(Min=50.0,Max=100.0))
	End Object
	Emitters(10)=MeshEmitter'MeshEmitter24'
	
	Begin Object class=SpriteEmitter Name=SpriteEmitter32
		RespawnDeadParticles=false
		SpinParticles=true
		UseSizeScale=true
		UseRegularSizeScale=false
		UniformSize=true
		AutomaticInitialSpawning=false
		BlendBetweenSubdivisions=true
		MaxParticles=5
		DetailMode=DM_SuperHigh
		AddLocationFromOtherEmitter=12
		StartLocationShape=PTLS_Sphere
		SphereRadiusRange=(Max=16.0)
		UseRotationFrom=PTRS_Actor
		StartSpinRange=(X=(Max=1.0))
		SizeScale(0)=(RelativeSize=0.2)
		SizeScale(1)=(RelativeTime=0.2,RelativeSize=1.0)
		SizeScale(2)=(RelativeTime=1.0,RelativeSize=1.5)
		StartSizeRange=(X=(Min=40.0,Max=60.0))
		InitialParticlesPerSecond=6.5
		Texture=Texture'ExplosionTex.Framed.exp1_frames'
		TextureUSubdivisions=2
		TextureVSubdivisions=4
		LifetimeRange=(Min=0.5,Max=0.5)
	End Object
	Emitters(11)=SpriteEmitter'SpriteEmitter32'
	
	Begin Object class=MeshEmitter Name=MeshEmitter25
		StaticMesh=StaticMesh'AtlasB1.Atlas.atlas-wreck_wheel'
		UseMeshBlendMode=false
		UseParticleColor=true
		UseCollision=true
		UseColorScale=true
		RespawnDeadParticles=false
		SpinParticles=true
		DampRotation=true
		AutomaticInitialSpawning=false
		Acceleration=(Z=-300.0)
		ExtentMultiplier=(X=0.5,Y=0.5,Z=0.5)
		DampingFactorRange=(X=(Min=0.4,Max=0.4),Y=(Min=0.4,Max=0.4),Z=(Min=0.3,Max=0.3))
		ColorScale(0)=(Color=(B=192,G=192,R=192,A=255))
		ColorScale(1)=(RelativeTime=0.85,Color=(B=128,G=128,R=128,A=255))
		ColorScale(2)=(RelativeTime=1.0,Color=(B=128,G=128,R=128))
		MaxParticles=1
		DetailMode=DM_High
		StartLocationOffset=(X=-80.0,Y=-64.0,Z=-32.0)
		UseRotationFrom=PTRS_Actor
		SpinsPerSecondRange=(X=(Max=0.3),Y=(Max=0.3),Z=(Max=0.3))
		StartSpinRange=(X=(Max=1.0))
		InitialParticlesPerSecond=500.0
		DrawStyle=PTDS_AlphaBlend
		LifetimeRange=(Min=2.0,Max=2.0)
		StartVelocityRange=(X=(Min=-200.0,Max=-300.0),Y=(Min=-300.0,Max=-500.0),Z=(Min=100.0,Max=100.0))
	End Object
	Emitters(12)=MeshEmitter'MeshEmitter25'
	
	Begin Object class=MeshEmitter Name=MeshEmitter5
		StaticMesh=StaticMesh'AW-2004Particles.Debris.Veh_Debris2'
		UseParticleColor=true
		UseColorScale=true
		RespawnDeadParticles=false
		SpinParticles=true
		AutomaticInitialSpawning=false
		Acceleration=(Z=-400.0)
		ColorScale(0)=(Color=(B=192,G=192,R=192,A=255))
		ColorScale(1)=(RelativeTime=0.85,Color=(B=128,G=128,R=128,A=255))
		ColorScale(2)=(RelativeTime=1.0,Color=(B=128,G=128,R=128))
		MaxParticles=15
		DetailMode=DM_SuperHigh
		StartLocationShape=PTLS_Sphere
		SphereRadiusRange=(Min=8.0,Max=8.0)
		SpinsPerSecondRange=(X=(Max=0.2),Y=(Max=0.2),Z=(Max=0.2))
		StartSpinRange=(X=(Max=1.0),Y=(Max=1.0),Z=(Max=1.0))
		StartSizeRange=(X=(Min=0.5),Y=(Min=0.5),Z=(Min=0.5))
		InitialParticlesPerSecond=5000.0
		DrawStyle=PTDS_AlphaBlend
		LifetimeRange=(Min=1.5,Max=2.0)
		StartVelocityRadialRange=(Min=300.0,Max=800.0)
		VelocityLossRange=(X=(Min=0.5,Max=1.0),Y=(Min=0.5,Max=1.0),Z=(Min=0.5,Max=1.0))
		GetVelocityDirectionFrom=PTVD_AddRadial
	End Object
	Emitters(13)=MeshEmitter'MeshEmitter5'
	
	Begin Object class=MeshEmitter Name=MeshEmitter6
		StaticMesh=StaticMesh'AW-2004Particles.Debris.Veh_Debris1'
		RenderTwoSided=true
		UseParticleColor=true
		UseColorScale=true
		RespawnDeadParticles=false
		SpinParticles=true
		AutomaticInitialSpawning=false
		Acceleration=(Z=-800.0)
		ColorScale(0)=(Color=(B=192,G=192,R=192,A=255))
		ColorScale(1)=(RelativeTime=0.85,Color=(B=128,G=128,R=128,A=255))
		ColorScale(2)=(RelativeTime=1.0,Color=(B=128,G=128,R=128))
		MaxParticles=15
		DetailMode=DM_SuperHigh
		StartLocationShape=PTLS_Sphere
		SphereRadiusRange=(Min=8.0,Max=8.0)
		SpinsPerSecondRange=(X=(Max=0.2),Y=(Max=0.2),Z=(Max=0.2))
		StartSpinRange=(X=(Max=1.0),Y=(Max=1.0),Z=(Max=1.0))
		StartSizeRange=(X=(Min=0.5),Y=(Min=0.5),Z=(Min=0.5))
		InitialParticlesPerSecond=5000.0
		DrawStyle=PTDS_AlphaBlend
		LifetimeRange=(Min=1.5,Max=2.0)
		StartVelocityRange=(Z=(Min=100.0,Max=300.0))
		StartVelocityRadialRange=(Min=300.0,Max=800.0)
		VelocityLossRange=(X=(Min=0.5,Max=1.0),Y=(Min=0.5,Max=1.0),Z=(Min=0.5,Max=1.0))
		GetVelocityDirectionFrom=PTVD_AddRadial
	End Object
	Emitters(14)=MeshEmitter'MeshEmitter6'
	
	AutoDestroy=true
	bNoDelete=false
}
