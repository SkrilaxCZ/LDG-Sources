class NitroThruster extends Emitter
	placeable;

#exec OBJ LOAD FILE="..\Textures\AW-2004Particles.utx"

simulated function SetThrust(float Amount)
{
	Emitters[0].StartSizeRange.X.Min = -0.1 - (Amount * 0.3);
	Emitters[0].StartSizeRange.X.Max = -0.2 - (Amount * 0.8);
}

simulated function SetThrustEnabled(bool bDoThrust)
{
	if(bDoThrust)
		Emitters[0].Disabled = false;
	else
		Emitters[0].Disabled = true;
}

DefaultProperties
{
	Begin Object Class=MeshEmitter Name=MeshEmitter2
		StaticMesh=AW-2004Particles.Weapons.TurretFlash
		UseParticleColor=True
		UseColorScale=True
		SpinParticles=True
		UniformSize=True
		ColorScale(1)=(RelativeTime=0.125000,Color=(B=112,G=200,R=255))
		ColorScale(2)=(RelativeTime=1.000000)
		CoordinateSystem=PTCS_Relative
		DrawStyle=PTDS_Translucent
		MaxParticles=3
		UseMeshBlendMode=false
		StartSpinRange=(Z=(Max=1.000000))
		StartSizeRange=(X=(Min=-0.500000,Max=-0.750000))
		LifetimeRange=(Min=0.100000,Max=0.200000)
		Name="MeshEmitter2"
	End Object
	Emitters(0)=MeshEmitter'MeshEmitter2'
	
	Begin Object Class=SpriteEmitter Name=SpriteEmitter3
		UseColorScale=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		UseRandomSubdivision=True
		CoordinateSystem=PTCS_Relative
		MaxParticles=30
		ColorScale(1)=(RelativeTime=0.125000,Color=(B=112,G=200,R=255))
		ColorScale(2)=(RelativeTime=1.000000)
		StartSpinRange=(X=(Max=1.000000))
		SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=0.250000)
		StartSizeRange=(X=(Min=10.000000,Max=10.000000))
		Texture=AW-2004Particles.Weapons.SmokePanels1
		TextureUSubdivisions=4
		TextureVSubdivisions=4
		LifetimeRange=(Min=0.100000,Max=0.100000)
		ParticlesPerSecond=100.0
		InitialParticlesPerSecond=100.0
		StartVelocityRange=(X=(Min=150.000000,Max=150.000000))
		Name="SpriteEmitter3"
	End Object
	Emitters(1)=SpriteEmitter'SpriteEmitter3'
	
	AmbientGlow=140
	bNoDelete=False
	AutoDestroy=True
	RemoteRole=ROLE_None
	bHardAttach=true
	CullDistance=12000.0
	LightType=LT_Steady
	LightEffect=LE_QuadraticNonIncidence
	LightBrightness=16
	LightSaturation=64
	LightRadius=8
	LightHue=42
	bDynamicLight=true
}
