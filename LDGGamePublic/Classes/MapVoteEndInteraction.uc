class MapVoteEndInteraction extends Interaction;

var PlayerController PC;
var RaceGameReplicationInfo RaceGRI;
var bool bVoteHide;

event Initialized()
{
	PC = ViewportOwner.Actor;
	RaceGRI = RaceGameReplicationInfo(PC.Level.GRI);
	log("Map Vote End Interaction initialised.");
}

function bool KeyEvent(EInputKey Key, EInputAction Action, FLOAT Delta )
{
   if (!RaceGRI.bMapVoteEnd || bVoteHide || PC.PlayerReplicationInfo.bOnlySpectator)
      return Super.KeyEvent(Key,Action,Delta);
      
	else
	{
		if ((Action == IST_Press) && (Key == IK_F3))
		{
			RacePRI(PC.PlayerReplicationInfo).SendMapEndVote(1);
			return true;
		}
		
		if ((Action == IST_Press) && (Key == IK_F7))
		{
			RacePRI(PC.PlayerReplicationInfo).SendMapEndVote(0);
			return true;
		}
		
		if ((Action == IST_Press) && (Key == IK_Backspace))
		{
			bVoteHide = True;
			return true;
		}
	}
      
	return Super.KeyEvent(Key,Action,Delta);

}
function PostRender(Canvas C)
{
	local float XL, YL;
	local string s;
	local int PosY;
	
	if (RaceGRI == None || !RaceGRI.bMapVoteEnd || bVoteHide || PC.PlayerReplicationInfo.bOnlySpectator)
		return;
	
	C.Font = class'HUDCDeathmatch'.static.GetConsoleFont(C);
	C.SetDrawColor(255,255,255,100);
	C.Style = 5; //Alpha
	
	PosY = C.ClipY * 0.85;
	
	s = "End Map?";
	
	C.StrLen(s, XL, YL);
	C.SetPos(C.ClipX/2 - XL/2, PosY);
	C.DrawText(s);
	
	PosY += YL * 1.25;
	
	s = "Yes (press F3):"@RaceGRI.Votes[1]$", No (press F7):"@RaceGRI.Votes[0];
	
	C.StrLen(s, XL, YL);
	C.SetPos(C.ClipX/2 - XL/2, PosY);
	C.DrawText(s);
	
	PosY += YL * 1.25;

	s = "Press Backspace to hide.";
	
	C.StrLen(s, XL, YL);
	C.SetPos(C.ClipX/2 - XL/2, PosY);
	C.DrawText(s);
}

event NotifyLevelChange()
{
	PC = None;
	Master.RemoveInteraction(self);
}

defaultproperties
{
    bVisible=True
	bRequiresTick=False
}
