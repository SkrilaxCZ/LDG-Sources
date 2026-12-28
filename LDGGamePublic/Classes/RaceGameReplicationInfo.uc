class RaceGameReplicationInfo extends ASGameReplicationInfo;

var byte Votes[2];
var bool bMapVoteEnd;

replication
{
	reliable if (Role == ROLE_Authority)
		Votes, bMapVoteEnd;
}

