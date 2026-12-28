class UTComp_ScoreBoard_RACE extends UTComp_ScoreBoard_AS;

simulated function PostBeginPlay()
{
	Super.PostBeginPlay();
	//no Attacker and no Defender
	Attacker = "";
	Defender = "";
}
