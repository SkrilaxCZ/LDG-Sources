class Message_RaceTeamRole extends Message_AssaultTeamRole;

static function ClientReceive( 
    PlayerController P,
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1, 
    optional PlayerReplicationInfo RelatedPRI_2,
    optional Object OptionalObject
    )
{
	local GameObjective GO;
	local bool			bNotify;

	super(LocalMessage).ClientReceive( P,Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject );

	if ( P.myHUD != None && P.myHUD.IsA('HUD_Assault') )
	{
		HUD_Assault(P.myHUD).CurrentObjective = None;	// force update
		GO		= HUD_Assault(P.myHUD).GetCurrentObjective();
		bNotify = HUD_Assault(P.myHUD).CanSpawnNotify();
	}

	if ( bNotify )
		AnnounceCurrentObjective( P, GO, true );	
	else
		AnnounceCurrentObjective( P, None, true );
}

static function string GetString(
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1, 
    optional PlayerReplicationInfo RelatedPRI_2,
    optional Object OptionalObject
    )
{
	return "";
}

static function color GetColor(
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1, 
    optional PlayerReplicationInfo RelatedPRI_2
    )
{
	if ( (RelatedPRI_1 != None) && (RelatedPRI_1.Team != None) )
	{
		if ( RelatedPRI_1.Team.TeamIndex == 0 )
			return default.RedColor;
		else
			return default.BlueColor;
	}
	else
		return default.DrawColor;
}

static function AnnounceCurrentObjective( PlayerController PC, GameObjective GO, bool bAttacking )
{
	local Sound	Announcer;

	if ( GO != None && GO.IsActive() && !GO.bOptionalObjective )
		Announcer = GO.Announcer_ObjectiveInfo;

	if ( Announcer != None )
		PC.QueueAnnouncement( Announcer.Name, 1, AP_NoDuplicates, 200 );
	else
		PC.QueueAnnouncement( '', 1, AP_NoDuplicates, 201 );	// Simple objective highlight
}
