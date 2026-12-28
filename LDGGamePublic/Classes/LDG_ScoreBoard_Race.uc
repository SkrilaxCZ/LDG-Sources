//=============================================================================
// LDG_ScoreBoard_Race
//=============================================================================

class LDG_ScoreBoard_Race extends ScoreBoard_Assault;

function PostBeginPlay()
{
	Super.PostBeginPlay();
	//no Attacker and no Defender
	Attacker = "";
	Defender = "";
}
