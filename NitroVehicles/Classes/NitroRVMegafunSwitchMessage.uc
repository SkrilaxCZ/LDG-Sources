//=============================================================================
// NitroRVMegafunSwitchMessage.
//=============================================================================
class NitroRVMegafunSwitchMessage extends LocalMessage;

static function string GetString(
	optional int Switch,
	optional PlayerReplicationInfo RelatedPRI_1, 
	optional PlayerReplicationInfo RelatedPRI_2,
	optional Object OptionalObject 
	)
{
	switch(Switch)
	{
		case 0:
			return "Quantum";
	
		case 1:
			return "EMP";
	
		case 2:
			return "Shock";
			
		case 3:
			return "Plasma";
			
		case 4:
			return "WebLauncher";
			
		default:
			return "Unspecified";
	}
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
