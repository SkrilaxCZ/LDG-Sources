class NitroAtlasPlasmaProjectile extends Projectile;

var Emitter Plasma;
var class<xEmitter> SparksType;
var class<Emitter> PlasmaType;

simulated function PreBeginPlay()
{
	default.DamageRadius = 0.0;
	DamageRadius = 0.0;
	Super.PreBeginPlay();
}

simulated function PostBeginPlay()
{	
	Super.PostBeginPlay();
	
	Velocity = Vector(Rotation);
	Velocity *= Speed;
	
  if (Level.NetMode != NM_DedicatedServer)
  {
		Plasma = spawn(PlasmaType, self,, Location, Rotation);
		Plasma.SetBase(self);
  }
}

simulated function PostNetBeginPlay()
{
	local PlayerController PC;

	Acceleration = Normal(Velocity) * 3000.0;
	
	if ( Level.NetMode == NM_DedicatedServer )
		return;
		
	if ( Level.bDropDetail || (Level.DetailMode == DM_Low) )
	{
		bDynamicLight = false;
		LightType = LT_None;
	}
	else
	{
		PC = Level.GetLocalPlayerController();
		if ( (PC == None) || (Instigator == None) || (PC != Instigator.Controller) )
		{
			bDynamicLight = false;
			LightType = LT_None;
		}
	}
}

simulated function ProcessTouch (Actor Other, vector HitLocation)
{
	local Vector X, RefNormal, RefDir;

	if (Other == Instigator)
		return;
		
	if (Other == Owner)
		return;

	if (Other.IsA('xPawn') && xPawn(Other).CheckReflect(HitLocation, RefNormal, Damage*0.25))
	{
		if (Role == ROLE_Authority)
		{
			X = Normal(Velocity);
			RefDir = X - 2.0*RefNormal*(X dot RefNormal);
			//Log("reflecting off"@Other@X@RefDir);
			Spawn(Class, Other,, HitLocation+RefDir*20, Rotator(RefDir));
		}
		Destroy();
	}
	else if ( !Other.IsA('Projectile') || Other.bProjTarget )
	{
		if ( Role == ROLE_Authority )
		{
			if ( Instigator == None || Instigator.Controller == None )
				Other.SetDelayedDamageInstigatorController( InstigatorController );
			Other.TakeDamage(Damage,Instigator,HitLocation,MomentumTransfer * Normal(Velocity),MyDamageType);
		}
		Explode(HitLocation, vect(0,0,1));
	}
}

simulated function Destroyed()
{
	if ( Plasma != None )
		Plasma.Destroy();

	Super.Destroyed();
}

simulated function Explode(vector HitLocation, vector HitNormal)
{
  if ( EffectIsRelevant(Location,false) )
		Spawn(SparksType,,, HitLocation, rotator(HitNormal));
		
	PlaySound(Sound'WeaponSounds.BioRifle.BioRifleGoo2');
	Destroy();
}

defaultproperties
{
	bIgnoreTerminalVelocity=true
	MaxEffectDistance=7000.0
	ExplosionDecal=class'LinkBoltScorch'
	PlasmaType=class'ONSGreenPlasmaSmallFireEffect'
	SparksType=class'LinkProjSparks'
  Damage=30
  DamageRadius=0.0
	MyDamageType=class'DamTypeNitroAtlasPlasma'
	Speed=15000
	MaxSpeed=15000
	MomentumTransfer=0
	ExploWallOut=0
	LifeSpan=4
	bDynamicLight=true
	LightType=LT_Steady
	LightEffect=LE_QuadraticNonIncidence
	LightRadius=3
	LightBrightness=255
	LightHue=100
	LightSaturation=100
	bFixedRotationDir=True
	Style=STY_Additive
	AmbientSound=Sound'WeaponSounds.ShockRifle.LinkGunProjectile'
	SoundRadius=50
	SoundVolume=255
	ForceType=FT_Constant
	ForceScale=5.0
	ForceRadius=30.0
	PrePivot=(X=10,Y=0,Z=0)
	FluidSurfaceShootStrengthMod=6.f
	CullDistance=+3500.0
  DrawType=DT_None
}