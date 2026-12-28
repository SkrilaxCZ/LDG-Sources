class LDGAssault extends ASGameInfo;

function ObjectiveDisabled( GameObjective DisabledObjective )
{
	local int			ForcedScore;
	local int			ObjectiveDisabledTime;
	local Controller	C;

	ObjectiveDisabledTime = RoundStartTime - RemainingTime;
	DisabledObjective.ObjectiveDisabledTime = ObjectiveDisabledTime;
 
	if ( IsPlaying() && DisabledObjective.DisabledBy != None )
	{
		// Hardcoded score
		ForcedScore = DisabledObjective.Score;
			
		if (ForcedScore > 0)
		{
			/* AwardAssaultScore can change DisabledBy, to award the Trophy to another player */
			DisabledObjective.AwardAssaultScore( ForcedScore );

			//log("ObjectiveCompleted Trophy given to" @ DisabledObjective.DisabledBy.Owner.GetHumanReadableName() );
			GameEvent("ObjectiveCompleted_Trophy", DisabledObjective.ObjectivePriority @ ObjectiveDisabledTime @ DisabledObjective.Objective_Info_Attacker, DisabledObjective.DisabledBy);
			ASPlayerReplicationInfo(DisabledObjective.DisabledBy).DisabledObjectivesCount++;
		}
		
		if ( PlayerController(DisabledObjective.DisabledBy.Owner) != None )
		{
			PlayerController(DisabledObjective.DisabledBy.Owner).ReceiveLocalizedMessage(class'Message_Awards', 0);

			for ( C=Level.ControllerList; C!=None; C=C.nextController )
				if ( PlayerController(C) != None && C != DisabledObjective.DisabledBy.Owner )
					PlayerController(C).ReceiveLocalizedMessage(class'Message_Awards', 1, DisabledObjective.DisabledBy);
		}
		//ScoreEvent(DisabledObjective.DisabledBy, ForcedScore, "Objective_Disabled");
    }
	//else if ( DisabledObjective.DisabledBy == None && !IsPlayingIntro() )
	//	log("DisabledObjective.DisabledBy == None" @ DisabledObjective );

	if ( !DisabledObjective.bOptionalObjective )
	{
		Teams[1-DisabledObjective.DefenderTeamIndex].ObjectivesDisabledCount++;
		Teams[1-DisabledObjective.DefenderTeamIndex].LastObjectiveTime = ObjectiveDisabledTime;
	}

	if ( IsPlaying() && DisabledObjective.DisabledBy != None )
	{
		if ( DisabledObjective.Announcer_DisabledObjective == None )
			QueueAnnouncerSound( '', 1, 255 );
		else
			QueueAnnouncerSound( DisabledObjective.Announcer_DisabledObjective.Name, 1, 255 );
	}
	LastDisabledObjective = DisabledObjective;

	super(xTeamGame).ObjectiveDisabled( DisabledObjective );
}

function ScoreKill(Controller Killer, Controller Other)
{
	//local Pawn Target;

	if ( !Other.bIsPlayer || ((Killer != None) && !Killer.bIsPlayer) )
	{
		Super(DeathMatch).ScoreKill(Killer, Other);
		if ( !bScoreTeamKills && (Killer != None) && Killer.bIsPlayer && (MaxLives > 0) )
			CheckScore(Killer.PlayerReplicationInfo);
		return;
	}

	if ( (Killer == None) || (Killer == Other)
		|| (Killer.PlayerReplicationInfo.Team != Other.PlayerReplicationInfo.Team) )
	{
		if ( (Killer!=None) && (Killer.PlayerReplicationInfo.Team != Other.PlayerReplicationInfo.Team) )
		{
			if ( Other.PlayerReplicationInfo.HasFlag != None )
			{
				Killer.AwardAdrenaline(ADR_MajorKill);
				GameObject(Other.PlayerReplicationInfo.HasFlag).bLastSecondSave = NearGoal(Other);
			}

	
				/*if (bScoreVictimsTarget)
				{
					Target = FindVictimsTarget(Other);
					if ( (Target!=None) && (Target.PlayerReplicationInfo!=None) &&
					       (Target.PlayerReplicationInfo.Team == Killer.PlayerReplicationInfo.Team) && CriticalPlayer(Target.Controller) )
					{
						Killer.PlayerReplicationInfo.Score+=1;
						Killer.PlayerReplicationInfo.NetUpdateTime = Level.TimeSeconds - 1;
						ScoreEvent(Killer.PlayerReplicationInfo,1,"team_protect_frag");
					}
				}
			}*/
		}
		Super(DeathMatch).ScoreKill(Killer, Other);
	}
	else if ( GameRulesModifiers != None )
		GameRulesModifiers.ScoreKill(Killer, Other);

	if ( !bScoreTeamKills )
	{
		if ( Other.bIsPlayer && (Killer != None) && Killer.bIsPlayer && (Killer != Other)
			&& (Killer.PlayerReplicationInfo.Team == Other.PlayerReplicationInfo.Team) )
		{
			Killer.PlayerReplicationInfo.Score -= 1;
			Killer.PlayerReplicationInfo.NetUpdateTime = Level.TimeSeconds - 1;
			ScoreEvent(Killer.PlayerReplicationInfo, -1, "team_frag");
		}
		if ( MaxLives > 0 )
			CheckScore(Killer.PlayerReplicationInfo);
		return;
	}
	if ( Other.bIsPlayer )
	{
		if ( (Killer == None) || (Killer == Other) )
		{
			Other.PlayerReplicationInfo.Team.Score -= 1;
			Other.PlayerReplicationInfo.Team.NetUpdateTime = Level.TimeSeconds - 1;
			TeamScoreEvent(Killer.PlayerReplicationInfo.Team.TeamIndex, 1, "team_frag");
		}
		else if ( Killer.PlayerReplicationInfo.Team != Other.PlayerReplicationInfo.Team )
		{
			Killer.PlayerReplicationInfo.Team.Score += 1;
			Killer.PlayerReplicationInfo.Team.NetUpdateTime = Level.TimeSeconds - 1;
			TeamScoreEvent(Killer.PlayerReplicationInfo.Team.TeamIndex, 1, "tdm_frag");
		}
		else if ( FriendlyFireScale > 0 )
		{
			Killer.PlayerReplicationInfo.NetUpdateTime = Level.TimeSeconds - 1;
			Killer.PlayerReplicationInfo.Score -= 1;
			Killer.PlayerReplicationInfo.Team.Score -= 1;
			Killer.PlayerReplicationInfo.Team.NetUpdateTime = Level.TimeSeconds - 1;
			TeamScoreEvent(Killer.PlayerReplicationInfo.Team.TeamIndex, 1, "team_frag");
		}
	}

	// check score again to see if team won
  if ( (Killer != None) && bScoreTeamKills )
		CheckScore(Killer.PlayerReplicationInfo);
}

event InitGame (string Options, out string Error)
{
	local bool bNoRandTeams;
	local bool bRedAttacksFirst;
	local LDGNoRandomTeams RandTeams;
	
	Super(TeamGame).InitGame(Options,Error);
		  
  RoundTimeLimit = Max(0,GetIntOption(Options,"RoundTimeLimit",RoundTimeLimit));
  PracticeTimeLimit = Max(0,GetIntOption(Options,"PracticeTimeLimit",PracticeTimeLimit));
  RoundLimit = Max(0,GetIntOption(Options,"RoundLimit",RoundLimit));
  MaxRounds = RoundLimit * 2;
  
  bNoRandTeams = false;
  
  foreach AllActors(class'LDGNoRandomTeams', RandTeams)
  {
  	bNoRandTeams = true;
  	bRedAttacksFirst = RandTeams.bRedAttacksFirst;
  	break;
  }
  
  if (bNoRandTeams)
  	FirstAttackingTeam = int(!bRedAttacksFirst);
  else
  	FirstAttackingTeam = Rand(2);
  
  ResetTimeDelay = Max(0,GetIntOption(Options,"ResetTimeDelay",ResetTimeDelay));
  ReinforcementsFreq = Max(0,GetIntOption(Options,"ReinforcementsFreq",ReinforcementsFreq));
  TimeLimit = 0;
  RemainingTime = (RoundTimeLimit + ResetTimeDelay + 1) * 60 * (MaxRounds + 2) + PracticeTimeLimit;
  
  if ( GameReplicationInfo != None )
    GameReplicationInfo.RemainingTime = RemainingTime;
}

defaultproperties
{
	HUDType="LDGGamePublic.LDG_Hud_Assault"
	MapListType="LDGGamePublic.LDGAssaultMapList"
	GameName="LDG Assault"
}
