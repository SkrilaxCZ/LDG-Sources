//===========================================================================
// Used as a conduit for voting and storage for checkpoint system.
//===========================================================================
class RacePRI extends ASPlayerReplicationInfo;

var RACE_Checkpoint CurrentCheckpoint;

var float NextVoteTime, NextInteractionCheckTime;

replication
{
	reliable if (Role < ROLE_Authority)
		SendMapEndVote;
}

simulated function PostNetBeginPlay()
{
	Super.PostNetBeginPlay();
	
	NextInteractionCheckTime = Level.TimeSeconds + 2;
}

simulated function Tick(float DT)
{
	if (Level.TimeSeconds < NextInteractionCheckTime)
		return;
	if (Level.NetMode == NM_DedicatedServer)
	{
		Disable('Tick');
		return;
	}
	if(PlayerController(Owner) != None && Viewport(PlayerController(Owner).Player) != None)
	{
		PlayerController(Owner).Player.InteractionMaster.AddInteraction(String(class'MapVoteEndInteraction'), PlayerController(Owner).Player);
		Disable('Tick');
	}
}

simulated function SendMapEndVote(byte bFinish)
{
	if (Level.TimeSeconds < NextVoteTime)
		return;
	NextVoteTime = Level.TimeSeconds + 1;
	LDGRace(Level.Game).NotifyMapEndVoted(PlayerController(Owner), bFinish);
}
