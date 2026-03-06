//-----------------------------------------------------------
//	Leveler Demolition Truck
//	Mark Gillard (aka MarZer)
//	Full Release 1.0 (bundled with AS-MZ-HighRise - July 12/2004)
//-----------------------------------------------------------
//   Modified Projectile By: Mr. Slate
//-----------------------------------------------------------

class NitroLVRDynamicSkyMine extends NitroTWBSkyMine;

var NitroLVR FoundLeveler;

simulated function PostBeginPlay()
{
	local vector RelVel;
	local float LevelerModYaw, GunModYaw;
	
	Super(Projectile).PostBeginPlay();
	
	if ( Level.NetMode != NM_DedicatedServer )
	{
		ProjectileEffect = spawn(ProjectileEffectClass, self,, Location, Rotation);
		ProjectileEffect.SetBase(self);
	}

	if(Role == Role_Authority)
	{
		FoundLeveler = NitroLVR(ONSWeaponPawn(Instigator).VehicleBase);
		RelVel = FoundLeveler.Velocity << FoundLeveler.Rotation;
		
		if(FoundLeveler.Rotation.Yaw < 0.0 && ONSWeaponPawn(Instigator).Gun.WeaponFireRotation.Yaw < 0.0)
		{
			LevelerModYaw = abs(FoundLeveler.Rotation.Yaw);
			GunModYaw = abs(ONSWeaponPawn(Instigator).Gun.WeaponFireRotation.Yaw);
		}
		else
		{
			LevelerModYaw = FoundLeveler.Rotation.Yaw;
			GunModYaw = ONSWeaponPawn(Instigator).Gun.WeaponFireRotation.Yaw;
		}
		
		if(FoundLeveler != None && (LevelerModYaw - GunModYaw) <= 16384/2.0f && (LevelerModYaw - GunModYaw) >= -16384/2.0f)
		 Speed = FClamp(Speed + RelVel.X, Speed, Speed + KarmaParams(FoundLeveler.KParams).KMaxSpeed);
	}
	else     //client side
	{
		foreach VisibleCollidingActors(class'NitroLVR',FoundLeveler, 500,Location)
			break;
		
		if(FoundLeveler!= None)
		{
			if(FoundLeveler.Rotation.Yaw < 0.0 && FoundLeveler.WeaponPawns[0].Gun.WeaponFireRotation.Yaw < 0.0)
			{
				LevelerModYaw = abs(FoundLeveler.Rotation.Yaw);
				GunModYaw = abs(FoundLeveler.WeaponPawns[0].Gun.WeaponFireRotation.Yaw);
			}
			else
			{
				LevelerModYaw = FoundLeveler.Rotation.Yaw;
				GunModYaw = FoundLeveler.WeaponPawns[0].Gun.WeaponFireRotation.Yaw;
			}
		
			if((LevelerModYaw - GunModYaw) <= 16384/2.0f && (LevelerModYaw - GunModYaw) >= -16384/2.0f)
			{
			  RelVel = FoundLeveler.Velocity << FoundLeveler.Rotation;
			  Speed = FClamp(Speed + RelVel.X, Speed, Speed + KarmaParams(FoundLeveler.KParams).KMaxSpeed);
			}
		}
	}

	Velocity = Speed * Vector(Rotation);
}


defaultproperties
{
	ChainReactionDelay=0.200000
	ComboRadius=550.000000
}
