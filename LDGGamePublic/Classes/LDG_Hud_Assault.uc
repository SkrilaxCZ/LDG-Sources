class LDG_Hud_Assault extends HUD_Assault;

var Color HUDYellowColor;

simulated function UpdateActorTracking( Canvas C )
{
	local Vehicle				V;
	local vector				ScreenPos;
	local int						i;
	local bool					bDriven;

	// Tracked Vehicle (Assumes only 1 per Assault Level) (eg. JunkYard's PRV or Glacier's Ion Plasma Tank)
	if ( TrackedVehicle == None && NextTrackedVehicleSearch < Level.TimeSeconds )
	{
		NextTrackedVehicleSearch = Level.TimeSeconds + 1;
		ForEach DynamicActors(class'Vehicle', V)
			if ( V.bHUDTrackVehicle )
			{
				TrackedVehicle = V;
				break;
			}
	}

		// FIXME -- Check that PlayerOwner.Pawn != WeaponPawn attached to TrackedVehicle
	//if ( TrackedVehicle != None && TrackedVehicle != PlayerOwner.Pawn )

	if ( TrackedVehicle != None && (TrackedVehicle!=PawnOwner) && TrackedVehicle.Health > 0
		&& !TrackedVehicle.bDeleteMe )
	{
		if (TrackedVehicle.IsA('ONSVehicle'))
		{
			bDriven = TrackedVehicle.bDriving;
			
			if (!bDriven)
			{
				for (i = 0; i < ONSVehicle(TrackedVehicle).WeaponPawns.Length; i++)
				{
					if (ONSVehicle(TrackedVehicle).WeaponPawns[i].bDriving)
					{
						bDriven = true;
						break;
					}
				}
			}
			
			if (bDriven)
				C.DrawColor = GetTeamColor( TrackedVehicle.Team );
			else
				C.DrawColor = HUDYellowColor;
		}
		else if (TrackedVehicle.bDriving)
			C.DrawColor		= GetTeamColor( TrackedVehicle.Team );
		else
			C.DrawColor		= HUDYellowColor;
		
		C.DrawColor.A	= 128;
		if ( DrawActorTracking( C, TrackedVehicle, false, ScreenPos ) )
			DrawTrackedVehicleIcon( C, TrackedVehicle, ScreenPos.X, ScreenPos.Y, 1.f );
	}

	// Tracked GameObject (eg. JunkYard Energy Core)
	if ( ASGRI != None && ASGRI.GameObject != None && PawnOwner != None
		&& ASGRI.GameObject.HolderPRI != PawnOwner.PlayerReplicationInfo )
	{
		C.DrawColor		= GoldColor;
		C.DrawColor.A	= 128;
		if ( DrawActorTracking( C, ASGRI.GameObject, false, ScreenPos ) )
			DrawTrackedGameObjectIcon( C, ScreenPos.X, ScreenPos.Y, 1.f );
	}
}

simulated function Color GetObjectiveColor( GameObjective GO, optional out byte bProgressPulsing )
{
	local Color	ObjColor;

	if (PlayerController(Owner).PlayerReplicationInfo != None && PlayerController(Owner).PlayerReplicationInfo.Team != None)
		ObjColor = GetTeamColor( PlayerController(Owner).PlayerReplicationInfo.Team.TeamIndex );
	else
		ObjColor = 	HUDYellowColor;

	if ( !GO.bOptionalObjective ) // Objective Progress Pulsing
	{
		if ( AttackerProgressUpdateTime > 0 )
		{
			ObjColor = ObjColor * (1-fPulse) + WhiteColor * fPulse;
			bProgressPulsing = 1;
		}
	}

	return ObjColor;
}

simulated function DrawTrackedVehicleIcon( Canvas C, Vehicle TrackedVehicle, float X, float Y, float Scale )
{
	local float	SizeScale, SizeX, SizeY, Ratio;
	local int i;
	local bool bDriven;

	if ( TrackedVehicle.VehicleIcon.Material == None )
		return;

	SizeScale	= ObjectiveScale * HUDScale * Scale;
	Ratio		= TrackedVehicle.VehicleIcon.SizeX / TrackedVehicle.VehicleIcon.SizeY;
	SizeX		= 32*SizeScale*ResScaleX;
	SizeY		= (32/Ratio)*SizeScale*ResScaleY;
	
	if ( TrackedVehicle.VehicleIcon.bIsGreyScale )
	{
		if (TrackedVehicle.IsA('ONSVehicle'))
		{
			bDriven = TrackedVehicle.bDriving;
			
			if (!bDriven)
			{
				for (i = 0; i < ONSVehicle(TrackedVehicle).WeaponPawns.Length; i++)
				{
					if (ONSVehicle(TrackedVehicle).WeaponPawns[i].bDriving)
					{
						bDriven = true;
						break;
					}
				}
			}
			
			if (bDriven)
				C.DrawColor = GetTeamColor( TrackedVehicle.Team );
			else
				C.DrawColor = HUDYellowColor;
		}
		else if (TrackedVehicle.bDriving)
			C.DrawColor = GetTeamColor( TrackedVehicle.Team );
		else
			C.DrawColor = HUDYellowColor;
	}
	else
		C.DrawColor = WhiteColor;
	
	C.DrawColor.A = 127 + 128*fPulse;
	C.Style		= ERenderStyle.STY_Alpha;

	C.SetPos(X - SizeX*0.5, Y - SizeY*0.5);
	C.DrawTile( TrackedVehicle.VehicleIcon.Material , SizeX, SizeY, 
		TrackedVehicle.VehicleIcon.X, TrackedVehicle.VehicleIcon.Y, TrackedVehicle.VehicleIcon.SizeX, TrackedVehicle.VehicleIcon.SizeY);
}

simulated function Draw3dObjectiveArrow( Canvas C )
{
	local Actor	TrackedActor;

	if ( PlayerOwner == None || ASGRI == None )
		return;

	if ( OBJPointingArrow == None )
	{
		OBJPointingArrow = Spawn(class'ObjectivePointingArrow', PlayerOwner );

		if ( OBJPointingArrow == None )
			return;
	}

	if (  ASGRI.GameObject != None && ASGRI.GameObject.HolderPRI != PawnOwner.PlayerReplicationInfo )
	{
		TrackedActor = ASGRI.GameObject;
		OBJPointingArrow.SetYellowColor( AttackerProgressUpdateTime > 0 );
	}
	else if ( CurrentObjective != None )
	{
		TrackedActor = CurrentObjective;
		if ( ObjectiveBoard != None && ObjectiveBoard.AnyPrimaryObjectivesCritical() )
			OBJPointingArrow.SetYellowColor( true );
		else
		{
			if (PlayerController(Owner).PlayerReplicationInfo != None && PlayerController(Owner).PlayerReplicationInfo.Team != None)
				OBJPointingArrow.SetTeamSkin( PlayerController(Owner).PlayerReplicationInfo.Team.TeamIndex, AttackerProgressUpdateTime > 0 );
			else
				OBJPointingArrow.SetYellowColor( true );
		}
	}

	if ( TrackedActor != None )
		OBJPointingArrow.Render( C, PlayerOwner, TrackedActor );
}

defaultproperties
{
	HUDYellowColor=(R=200,G=200,B=0,A=255)
}
