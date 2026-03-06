//=============================================================================
// NitroRVMultiSwitchMessage.
//=============================================================================
class NitroRVMultiSwitchMessage extends LocalMessage;

static function string GetString(
	optional int Switch,
	optional PlayerReplicationInfo RelatedPRI_1, 
	optional PlayerReplicationInfo RelatedPRI_2,
	optional Object OptionalObject 
	)
{
	if(Switch == 0)
		return "Quantum";
	else if(Switch == 1)
		return "EMP";
	else if(Switch == 2)
		return "WebLauncher";
	else
		return "Unspecified";
}

defaultproperties
{
	bIsUnique=True
	bIsConsoleMessage=False
	bFadeMessage=True
	Lifetime=4
	DrawColor=(B=0,G=255,R=255,A=255)
	DrawPivot=DP_LowerMiddle
	PosX=0.500000
	PosY=1.000000
	FontSize=1
}
