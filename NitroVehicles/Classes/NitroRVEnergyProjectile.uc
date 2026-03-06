//===========================================================
// NitroRVEnergyProjectile
// Based on EONS Scorpion by Wail of Suicide
//===========================================================

class NitroRVEnergyProjectile extends Projectile;

var class<Emitter>  ProjectileEffectClass;
var Emitter         ProjectileEffect;
var class<Emitter>  ExplosionEmitterClass;
var() int						DriverDamage;

simulated function PostBeginPlay()
{
	local Rotator R;
		
	if (Level.NetMode != NM_DedicatedServer)
	{
		ProjectileEffect = spawn(ProjectileEffectClass, self,, Location, Rotation);
		ProjectileEffect.SetBase(self);
	}
	
	Super.PostBeginPlay();
	
	Velocity += Speed * Vector(Rotation);
	Velocity.Z += TossZ;
	
	R = Rotation;
	R.Roll = 32768;
	SetRotation(R);
}

simulated function ProcessTouch(Actor Other, Vector HitLocation)
{
	if ( Other != Instigator )
	{
		SpawnEffects(HitLocation, -1 * Normal(Velocity) );
		Explode(HitLocation,Normal(HitLocation-Other.Location));
	}
}

simulated function SpawnEffects( vector HitLocation, vector HitNormal )
{		
	if ( EffectIsRelevant(Location,false) )
	{
		PlaySound(ImpactSound,,8*TransientSoundVolume);
		
		Spawn(ExplosionEmitterClass,,,Location);
	
		if ( (ExplosionDecal != None) && (Level.NetMode != NM_DedicatedServer) )
			Spawn(ExplosionDecal,self,,HitLocation, rotator(-HitNormal));
	}
}

simulated function Landed( vector HitNormal )
{
	SpawnEffects( Location, HitNormal );
	Explode(Location, HitNormal);
}

simulated function HitWall (vector HitNormal, actor Wall)
{
	Landed(HitNormal);
}

simulated function Explode(vector HitLocation, vector HitNormal)
{
	if ( Role == ROLE_Authority )
		HurtRadius(Damage, DamageRadius, MyDamageType, MomentumTransfer, Location);
		
	Destroy();
}

simulated function Destroyed()
{
	if (ProjectileEffect != None)
	  ProjectileEffect.Destroy();
	 
	Super.Destroyed();
}

simulated function HurtRadius( float DamageAmount, float DamageRadius, class<DamageType> DamageType, float Momentum, vector HitLocation )
{
	local actor Victims;
	local float damageScale, dist;
	local vector dir;
	local bool bRegeneratedNitro;

	if( bHurtEntry )
		return;

	bHurtEntry = true;
	bRegeneratedNitro = false;
	foreach VisibleCollidingActors( class 'Actor', Victims, DamageRadius, HitLocation )
	{
		// don't let blast damage affect fluid - VisibleCollisingActors doesn't really work for them - jag
		if( (Victims != self) && (Victims.Role == ROLE_Authority) && (!Victims.IsA('FluidSurfaceInfo')) )
		{
			dir = Victims.Location - HitLocation;
			dist = FMax(1,VSize(dir));
			dir = dir/dist;

			//damage amount is fixed among whole area
			Victims.TakeDamage
			(
				DamageAmount,
				Instigator,
				Victims.Location - 0.5 * (Victims.CollisionHeight + Victims.CollisionRadius) * dir,
				(damageScale * Momentum * dir),
				DamageType
			);
			
			if (!bRegeneratedNitro && NitroVehicle(Instigator) != None && Pawn(Victims) != None && ( !Level.Game.bTeamGame || (NitroVehicle(Instigator).GetTeamNum() != Pawn(Victims).GetTeamNum()) ))
			{
				NitroVehicle(Instigator).RegenNitro(15);
				bRegeneratedNitro = false;
			}
			
			//driver damage is fixed among whole area
			if (Instigator != None && Vehicle(Victims) != None && Vehicle(Victims).Health > 0)
				DoDriverDamage(Vehicle(Victims), Instigator.Controller, DamageType, Momentum, HitLocation);
		}
	}
	bHurtEntry = false;
}

function DoDriverDamage(Vehicle Veh, Controller EventInstigator, class<DamageType> DamageType, float Momentum, vector HitLocation)
{
	local int i;
	local float dist;
	local vector dir;

	//if driver has collision, whatever is causing the radius damage will hit the driver by itself
	if (EventInstigator == None || Veh.Driver == None || Veh.Driver.bCollideActors || Veh.bRemoteControlled)
		return;

	dir = Veh.Driver.Location - HitLocation;
	dist = FMax(1, VSize(dir));
	dir = dir/dist;

	Veh.Driver.SetDelayedDamageInstigatorController(EventInstigator);
	Veh.Driver.TakeDamage(DriverDamage, EventInstigator.Pawn, Veh.Driver.Location - 0.5 * (Veh.Driver.CollisionHeight + Veh.Driver.CollisionRadius) * dir,
			   Momentum * dir, DamageType );
			   
	if (NitroVehicle(Instigator) != None && !NitroVehicle(Instigator).bShielded && ( !Level.Game.bTeamGame || (NitroVehicle(Instigator).GetTeamNum() != Veh.GetTeamNum()) ))
		NitroVehicle(Instigator).RegenDriver(DriverDamage * Veh.DriverDamageMult);
			   
	if (Veh.IsA('ONSVehicle'))
	{
		for (i = 0; i < ONSVehicle(Veh).WeaponPawns.length; i++)
			if (!ONSVehicle(Veh).WeaponPawns[i].bCollideActors)
				DoDriverDamage(ONSVehicle(Veh).WeaponPawns[i], EventInstigator, DamageType, Momentum, HitLocation);
	}
}

defaultproperties
{
	bIgnoreTerminalVelocity=true
	ProjectileEffectClass=Class'NitroRVEnergyProjectileEffect'
	ExplosionEmitterClass=Class'NitroRVEnergyHitRed'
	Physics=PHYS_Falling
	Speed=4000.00
	MaxSpeed=12000.00
	TossZ=225.0
	DriverDamage=33.00
	Damage=60.00
	DamageRadius=240.00
	MomentumTransfer=30000.00
	MyDamageType=Class'DamTypeNitroRVEnergy'
	ImpactSound=Sound'EnergyBallExplode'
	ExplosionDecal=Class'XEffects.LinkBoltScorch'
	CullDistance=8000.00
	LifeSpan=3.00
	DrawScale=0.30
	AmbientGlow=100
	SoundVolume=255
	SoundRadius=100.00
	bProjTarget=True
	ForceType=FT_Constant
	ForceRadius=60.00	
	ForceScale=5.00
}