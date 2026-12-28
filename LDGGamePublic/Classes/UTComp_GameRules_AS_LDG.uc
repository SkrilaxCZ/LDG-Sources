class UTComp_GameRules_AS_LDG extends UTComp_GameRules;

function ScoreKill(Controller Killer, Controller Killed)
{
	local UTComp_PRI uPRI;
	
	if (Killed != None && Killed.PlayerReplicationInfo != None)
	{
		//Suicide
		if (Killer == None || Killer == Killed || Killer.PlayerReplicationInfo == None)
		{
			uPRI = class'UTComp_Util'.static.GetUTCompPRIFor(Killed);
			if (uPRI != None)
			{
				uPRI.RealDeaths++;
			}
		}
		else
		{
			//Team game - check TK
			if (Level.Game.bTeamGame && Killer.PlayerReplicationInfo.Team != None && Killed.PlayerReplicationInfo.Team != None && Killer.PlayerReplicationInfo.Team == Killed.PlayerReplicationInfo.Team)
			{				
				// check vehicle
				if (!IsFarming(Killer, true) && !IsFarming(Killed, false))
				{	
					uPRI = class'UTComp_Util'.static.GetUTCompPRIFor(Killer);
					if (uPRI != None)
					{
						uPRI.RealKills--;
					}
				}
			}
			else
			{			
				//normal kill - check vehicle
				if (!IsFarming(Killer, true) && !IsFarming(Killed, false))
				{	
					uPRI = class'UTComp_Util'.static.GetUTCompPRIFor(Killer);
				
					if(uPRI != None)
					{
						uPRI.RealKills++;
					}
					
					uPRI = class'UTComp_Util'.static.GetUTCompPRIFor(Killed);
					
					if(uPRI != None)
					{
						uPRI.RealDeaths++;
					}
				}
			}
		}
	}
	
	if ( NextGameRules != None )
		NextGameRules.ScoreKill(Killer,Killed);
}