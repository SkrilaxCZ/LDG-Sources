class UTComp_ScoreBoard_NEW_RACE extends UTComp_ScoreBoard_NEW_AS;

simulated function PostBeginPlay()
{
	Super.PostBeginPlay();
	//no Attacker and no Defender
	Attacker = "";
	Defender = "";
}
