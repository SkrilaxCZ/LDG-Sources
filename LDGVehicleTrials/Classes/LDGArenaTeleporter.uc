class LDGArenaTeleporter extends Teleporter;

simulated function PostTouch( actor Other )
{
	local CollisionReplicationInfo cPRI;
	local Teleporter D,Dest[16];
	local ShieldOnlyGun SOG;
	local bool bAccepted;
	local int i;
	
	if( (InStr( URL, "/" ) >= 0) || (InStr( URL, "#" ) >= 0) )
	{
		// Teleport to a level on the net.
		if( (Role == ROLE_Authority) && (Pawn(Other) != None)
			&& Pawn(Other).IsHumanControlled() )
			Level.Game.SendPlayer(PlayerController(Pawn(Other).Controller), URL);
	}
	else
	{
		// Teleport to a random teleporter in this local level, if more than one pick random.
		
		foreach AllActors( class 'Teleporter', D )
			if( string(D.tag)~=URL && D!=Self )
			{
				Dest[i] = D;
				i++;
				if ( i > arraycount(Dest) )
					break;
			}
		
		i = rand(i);
		if( Dest[i] != None )
		{
			// Teleport the actor into the other teleporter.
			if ( Other.IsA('Pawn') )
				Other.PlayTeleportEffect(false, true);
				
			bAccepted = Dest[i].Accept( Other, self );
			
			if ( Pawn(Other) != None )
			{
				TriggerEvent(Event, self, Pawn(Other));
				
				if (bAccepted && xPawn(Other) != None)
				{
					//Set collision
					Other.SetCollision(true, true, true);
					
					cPRI = class'CollisionReplicationInfo'.static.GetReplInfo(Pawn(Other).PlayerReplicationInfo);
					if (cPRI != None)
					{
						cPRI.SetBlock(true);
						cPRI.OwnerEnteredArena();
					}
					
					//Allow shieldgun fire
					if (Role == ROLE_Authority)
					{
						SOG = ShieldOnlyGun(xPawn(Other).FindInventoryType(class'ShieldOnlyGun'));
						if (SOG != None)
							SOG.UnlockPrimary();
							
						//Add AR
						xPawn(Other).CreateInventory("XWeapons.AssaultRifle");
					}
				}
			}
		}
	}
}
