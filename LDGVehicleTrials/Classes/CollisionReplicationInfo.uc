class CollisionReplicationInfo extends LinkedReplicationInfo;

var bool bBlocking;
var Pawn PlayerPawn;
var string ArenaMusic;

var bool bClientPlaysArenaSong;

replication
{	
	reliable if (Role == ROLE_Authority)
		bBlocking, PlayerPawn;
}

simulated function PostNetReceive()
{
	if (PlayerPawn != None && PlayerPawn.Health > 0)
	{
		PlayerPawn.bBlockZeroExtentTraces = bBlocking;
		PlayerPawn.bBlockNonZeroExtentTraces = bBlocking;
	}
	
	Super.PostNetReceive();
}

function SetBlock(bool bNewBlock)
{
	bBlocking = bNewBlock;
	
	if (PlayerPawn != None && PlayerPawn.Health > 0)
	{
		PlayerPawn.bBlockZeroExtentTraces = bNewBlock;
		PlayerPawn.bBlockNonZeroExtentTraces = bNewBlock;
	}
	
	NetUpdateTime = Level.TimeSeconds - 1;
}

function SetPawn(Pawn NewPawn)
{
	PlayerPawn = NewPawn;
	SetBlock(bBlocking);

	if (PlayerController(Owner) != None && bClientPlaysArenaSong && Level.Song != "")
		SetTimer(15.0, false);
}

function OwnerEnteredArena()
{		
	if (PlayerController(Owner) != None && !bClientPlaysArenaSong && ArenaMusic != "")
	{
		bClientPlaysArenaSong = true;
		SetTimer(0.0, false);
		PlayerController(Owner).ClientSetMusic(ArenaMusic, MTRAN_SlowFade);
	}
}

function Timer()
{
	if (PlayerController(Owner) != None && bClientPlaysArenaSong && Level.Song != "")
	{
		bClientPlaysArenaSong = false;
		PlayerController(Owner).ClientSetMusic(Level.Song, MTRAN_SlowFade);
	}
}

static function CollisionReplicationInfo GetReplInfo(PlayerReplicationInfo PRI)
{
	local LinkedReplicationInfo lPRI;

	lPRI = PRI.CustomReplicationInfo;
	
	while (lPRI != None)
	{
		if (CollisionReplicationInfo(lPRI) != None)
			return CollisionReplicationInfo(lPRI);
			
		lPRI = lPRI.NextReplicationInfo;
	}
	
	return None;
}

defaultproperties
{
	bNetNotify=true
	bBlocking=true
}