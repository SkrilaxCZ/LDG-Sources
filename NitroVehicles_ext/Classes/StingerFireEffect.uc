class StingerFireEffect extends Emitter;

#exec OBJ LOAD FILE="..\Textures\ee_atlas_plus.utx"

simulated function PostNetBeginPlay()
{
	local PlayerController PC;
	
	Super.PostNetBeginPlay();
		
	PC = Level.GetLocalPlayerController();
	if ( (PC.ViewTarget == None) || (VSize(PC.ViewTarget.Location - Location) > 5000) )
		Emitters[2].Disabled = true;
}	

DefaultProperties
{
    Begin Object Class=SpriteEmitter Name=SpriteEmitter14
        UseDirectionAs=PTDU_Scale
        UseColorScale=True
        ColorScale(0)=(Color=(B=225,G=225,R=64))
        ColorScale(1)=(RelativeTime=0.800000,Color=(B=255,G=255,R=64))
        ColorScale(2)=(RelativeTime=1.000000,Color=(B=255,G=255,R=64))
        CoordinateSystem=PTCS_Relative
        MaxParticles=2
        StartLocationOffset=(X=92.500000)
        SpinParticles=True
        StartSpinRange=(X=(Max=1.000000))
        StartSizeRange=(X=(Min=100.000000,Max=150.000000))
        UniformSize=True
        InitialParticlesPerSecond=8000.000000
        Texture=Texture'AW-2004Particles.Weapons.PlasmaStar'
        LifetimeRange=(Min=0.200000,Max=0.200000)
        WarmupTicksPerSecond=2.000000
        RelativeWarmupTime=2.000000
        Name="SpriteEmitter14"
    End Object
    Emitters(0)=SpriteEmitter'SpriteEmitter14'
    Begin Object Class=SpriteEmitter Name=SpriteEmitter15
        UseDirectionAs=PTDU_Right
        CoordinateSystem=PTCS_Relative
        MaxParticles=1
        StartLocationOffset=(X=50.000000)
        StartSizeRange=(X=(Min=-110.000000,Max=-110.000000),Y=(Min=74.000000,Max=74.000000))
        InitialParticlesPerSecond=500.000000
        AutomaticInitialSpawning=False
        Texture=Texture'ee_atlas_plus.PlasmaHeadCyan'
        LifetimeRange=(Min=0.200000,Max=0.200000)
        StartVelocityRange=(X=(Max=10.000000))
        VelocityLossRange=(X=(Min=1.000000,Max=1.000000))
        WarmupTicksPerSecond=2.000000
        RelativeWarmupTime=2.000000
        Name="SpriteEmitter15"
    End Object
    Emitters(1)=SpriteEmitter'SpriteEmitter15'
    Begin Object Class=SpriteEmitter Name=SpriteEmitter16
        UseColorScale=True
        ColorScale(1)=(RelativeTime=0.100000,Color=(B=225,G=225,R=64))
        ColorScale(2)=(RelativeTime=0.500000,Color=(B=255,G=255,R=96))
        ColorScale(3)=(RelativeTime=1.000000)
        CoordinateSystem=PTCS_Relative
        MaxParticles=20
        StartLocationOffset=(X=85.000000)
        SpinParticles=True
        SpinsPerSecondRange=(X=(Max=0.200000))
        StartSpinRange=(X=(Max=1.000000))
        UseSizeScale=True
        DetailMode=DM_High
        UseRegularSizeScale=False
        SizeScale(0)=(RelativeSize=3.000000)
        SizeScale(1)=(RelativeTime=1.000000)
        StartSizeRange=(X=(Min=18.750000,Max=26.250000))
        UniformSize=True
        Texture=Texture'AW-2004Particles.Weapons.SmokePanels1'
        TextureUSubdivisions=4
        TextureVSubdivisions=4
        BlendBetweenSubdivisions=True
        LifetimeRange=(Min=0.400000,Max=0.400000)
        StartVelocityRange=(X=(Min=-500.000000,Max=-500.000000))
        WarmupTicksPerSecond=1.000000
        RelativeWarmupTime=2.000000
        Name="SpriteEmitter16"
    End Object
    Emitters(2)=SpriteEmitter'SpriteEmitter16'
    bNoDelete=False
}
