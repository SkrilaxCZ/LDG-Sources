class MutUTCompLDG extends MutUTComp;

function ModifyLogin(out string Portal, out string Options)
{
    local int iTempInt, iTempInt2;
    local string sTempStr;

    // Remove the preferred team
    iTempInt = InStr(Caps(Options), "?TEAM=");
    sTempStr = Mid(Options, iTempInt + 1);
    iTempInt2 = InStr(sTempStr, "?");

    if (iTempInt2 != -1)
        sTempStr = Left(Options, iTempInt)$Mid(sTempStr, iTempInt2);
    else
        sTempStr = Left(Options, iTempInt);

    Super.ModifyLogin(Portal, Options);
}  

function bool CheckReplacement(Actor Other, out byte bSuperRelevant)
{
	local LinkedReplicationInfo lPRI;
	local UTComp_PRI uPRI;

	if(Weapon_LinkTurret(Other) != None)
		Weapon_LinkTurret(Other).FireModeClass[0] = class'UTComp_LinkTurret_Fire';
	else if (PlayerController(Other) != None)
		PlayerController(Other).PawnClass = PawnType;
	else if (Bot(Other) != None)
		Bot(Other).PreviousPawnClass = PawnType;
	else if (PlayerReplicationInfo(Other) != None)
	{
		// Some exclusions
		if (MessagingSpectator(Other.Owner) == None && Mutator(Other.Owner) == None)
		{
			uPRI = Spawn(PRIType, Other.Owner);		
			
			if(PlayerReplicationInfo(Other).CustomReplicationInfo != None)
			{
				lPRI = PlayerReplicationInfo(Other).CustomReplicationInfo;
			
				PlayerReplicationInfo(Other).CustomReplicationInfo = uPRI;
				
				if (uPRI.NextReplicationInfo != None)
					uPRI.NextReplicationInfo.NextReplicationInfo = lPRI;
				else
					uPRI.NextReplicationInfo = lPRI;
			}
			else
				PlayerReplicationInfo(Other).CustomReplicationInfo = uPRI;
		}

	}
	
	if (Other.IsA('UDamagePack') && !bEnableDoubleDamage)
	   return false;
	
	return true;
}

defaultproperties
{
	FriendlyName="UTComp Version LDG for AS"
	Description="A mutator for warmup, brightskins, hitsounds, and various other features - with enhancements for LDG Racing / Assault."
	
	MyVersionSuffix="AS"
	GameRulesType=class'UTComp_GameRules_AS_LDG'
	
	HudType[5]=(OldClass=class'Hud_Assault',NewClass=class'UTComp_Hud_Assault_LDG')
	HudType[6]=(OldClass=class'LDG_Hud_Assault',NewClass=class'UTComp_Hud_Assault_LDG')
	HudType[7]=(OldClass=class'LDG_Hud_Race',NewClass=class'UTComp_Hud_Race')
	
	ScoreBoardType[2]=(OldClass=class'ScoreBoard_Assault',NewClass=class'UTComp_ScoreBoard_AS',NewClassEnh=class'UTComp_ScoreBoard_NEW_AS')
	ScoreBoardType[3]=(OldClass=class'LDG_ScoreBoard_Race',NewClass=class'UTComp_ScoreBoard_RACE',NewClassEnh=class'UTComp_ScoreBoard_NEW_RACE')
}
