//-----------------------------------------------------------
//
//-----------------------------------------------------------
class LDGRaceMessage extends CriticalEventPlus;

var Sound RejectSound;

var color RedColor;

static simulated function ClientReceive(
	PlayerController P,
	optional int Switch,
	optional PlayerReplicationInfo RelatedPRI_1,
	optional PlayerReplicationInfo RelatedPRI_2,
	optional Object OptionalObject
	)
{
	Super.ClientReceive(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);

	P.ClientPlaySound(default.RejectSound);
}

static function string GetString(
	optional int Switch,
	optional PlayerReplicationInfo RelatedPRI_1,
	optional PlayerReplicationInfo RelatedPRI_2,
	optional Object OptionalObject
	)
{
	if (Switch == 1)
		return "You attempted to bypass a checkpoint.";
		
	return "You missed a checkpoint.";
}

static function color GetColor(
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1,
    optional PlayerReplicationInfo RelatedPRI_2
    )
{
	return Default.RedColor;
}

static function GetPos(int Switch, out EDrawPivot OutDrawPivot, out EStackMode OutStackMode, out float OutPosX, out float OutPosY)
{
	Super.GetPos(Switch, OutDrawPivot, OutStackMode, OutPosX, OutPosY);
	OutPosY = 0.75;
}

static function bool IsConsoleMessage(int Switch)
{
 	return false;
}

DefaultProperties
{
	RedColor=(R=255,G=0,B=0,A=255)
	Lifetime=2.5
	StackMode=SM_Down
    PosY=0.10
    RejectSound=Sound'MenuSounds.denied1'
    bIsUnique=false
    bIsPartiallyUnique=true
}
