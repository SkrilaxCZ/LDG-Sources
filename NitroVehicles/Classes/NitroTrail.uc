class NitroTrail extends Emitter;

var float KillOpacityBegin;
var bool bSmoothKill;

//if timer is set, destroy myself after x seconds
simulated function SmoothKill()
{
	KillOpacityBegin = Emitters[0].Opacity;
	bSmoothKill = true;
}

simulated function Tick(float dt)
{
	Super.Tick(dt);
	
	if (bSmoothKill)
	{
		Emitters[0].Opacity -= ( dt / TrailEmitter(Emitters[0]).PointLifetime ) * KillOpacityBegin;
		
		if (Emitters[0].Opacity < 0.01)
			Destroy();
	}
}

defaultproperties
{
	bNoDelete=false
	bBlockActors=False
	RemoteRole=ROLE_None
	Physics=PHYS_None
	bHardAttach=True
	CullDistance=8000.0
	
	Begin Object Class=TrailEmitter Name=TrailEmitter4
    TrailShadeType=PTTST_PointLife
    TrailLocation=PTTL_FollowEmitter
    MaxPointsPerTrail=200
    DistanceThreshold=20.000000
    UseCrossedSheets=True
    PointLifeTime=0.750000
    UniformSize=True
    AutomaticInitialSpawning=False
    ColorScale(0)=(Color=(B=255,G=255,R=255))
    MaxParticles=1
    SizeScale(0)=(RelativeSize=1.000000)
		SizeScale(1)=(RelativeTime=1.000000)
    StartSizeRange=(X=(Min=80.000000,Max=80.000000))
    InitialParticlesPerSecond=5000.000000
    Texture=Texture'AW-2k4XP.Cicada.MissileTrail1a'
    SecondsBeforeInactive=0.000000
    LifetimeRange=(Min=50.000000,Max=50.000000)
  End Object
  Emitters(0)=TrailEmitter'TrailEmitter4'
}