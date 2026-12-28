//=============================================================================
// RaceGameInfo.
//=============================================================================
class LDGRace extends ASGameInfo;

struct MapEndVote
{
	var PlayerController thePlayer;
	var byte				Vote;
};

var array<MapEndVote>	MapEndVoters;

var RACE_PreFinishVolume		MapEndVolume;
var array<RACE_Checkpoint>	CheckpointList;
var int		MapTimeExtensions; //From PreFinish volume
var float 	VoteProcessTime;	//Delay before voting will be processed
var bool		bManualCheckEndGame;	//Socio
var float	NextCheckEndGameTime; //Socio


//===========================================================================
// Checkpoint system
//===========================================================================
function SetMapEndVolume(RACE_PreFinishVolume PFV)
{
	MapEndVolume = PFV;
	if (MapEndVolume != None)
	{
		MapTimeExtensions = MapEndVolume.TimeExtensionsMinutes * 2 * 60; // rounds * seconds
		MapEndVolume.OnTouch = OpenMapEndVoting;
	}

	//Don't yet know how we want to implement this.

}

function SetTrialMap()
{
	if (MapEndVolume == None)
		bManualCheckEndGame = True;

}

function AddCheckpoint(RACE_Checkpoint C)
{
	C.NotifyTouched = CheckpointHit;
	CheckpointList[CheckpointList.Length] = C;
}

function CheckpointHit(Pawn P, RACE_Checkpoint RC)
{
	local int i;
	local ONSWeaponPawn OWP;
	local RacePRI myPRI;
	local bool bIsUsingPax;
	
	myPRI = RacePRI(P.PlayerReplicationInfo);
	bIsUsingPax = false;
	
	if (myPRI == None)
	{
		// Normally, use the driver's PRI, but in case there's no driver,
		// then pick the first possible pax
		if (ONSVehicle(P) != None)
		{
			for (i=0; i<ONSVehicle(P).WeaponPawns.length; i++)
			{
				OWP = ONSVehicle(P).WeaponPawns[i];
				if (RacePRI(OWP.PlayerReplicationInfo) != None)
				{
					myPRI = RacePRI(OWP.PlayerReplicationInfo);
					bIsUsingPax = true;
					break;
				}
			}
		}
	}
	
	// We could always here pick the PRI with the worst checkpoint
	// but this is only to prevent abuse of checkpoints by switching to pax seat
	
	if (myPRI == None)
		return;
	
	if (RC.ActiveState == AS_Reject || (myPRI.CurrentCheckpoint == None && RC.Position != 0) || RacePRI(P.PlayerReplicationInfo).CurrentCheckpoint.Position + 1 < RC.Position)
	{
		TeleportPlayer(P);
		if (PlayerController(P.Controller) != None)
		{
			if (bIsUsingPax)
				PlayerController(P.Controller).ReceiveLocalizedMessage(class'LDGRaceMessage', 1);
			else
				PlayerController(P.Controller).ReceiveLocalizedMessage(class'LDGRaceMessage', 0);
		}
		return;
	}
	
	if (myPRI.CurrentCheckpoint == None || RC.Position > myPRI.CurrentCheckpoint.Position)
		myPRI.CurrentCheckpoint = RC;

	if (ONSVehicle(P) != None)
	{
		for (i=0; i<ONSVehicle(P).WeaponPawns.length; i++)
		{
			OWP = ONSVehicle(P).WeaponPawns[i];
			if (RacePRI(OWP.PlayerReplicationInfo) != None)
			{
				myPRI = RacePRI(OWP.PlayerReplicationInfo);
				
				if (myPRI.CurrentCheckpoint == None || RC.Position > myPRI.CurrentCheckpoint.Position)
					myPRI.CurrentCheckpoint = RC;
			}
		}
	}
}

function ModifyCheckpoints(Name ActiveObjTag, Name DisabledObjTag)
{
	local int 			i;
	local bool			bPathModified;
		
	//Enable or disable checkpoints based on tag here.
	for (i=0; i < CheckpointList.Length; i++)
	{
		if(CheckpointList[i].DisabledOnObjectiveTag == DisabledObjTag)
		{
			CheckpointList[i].DisableCP();
			if	(CheckpointList[i].Position == 0)
				bPathModified = True;
			CheckpointList.Remove(i, 1);

			i--;
		}
		
		else if (CheckpointList[i].EnabledOnObjectiveTag == ActiveObjTag)
		{
			CheckpointList[i].EnableCP();
			if	(CheckpointList[i].Position == 0)
				bPathModified = True;
		}
	}
	
	//Remove existing checkpoints from the players if the list was modified (no modification implies path is current.)
	if (bPathModified)
	{
		for (i=0; i < GameReplicationInfo.PRIArray.Length; i++)
			RacePRI(GameReplicationInfo.PRIArray[i]).CurrentCheckpoint = None;
	}
}

function TeleportPlayer(Pawn P)
{
	local vector NewLoc;
	local rotator NewRot;
	local PlayerStart Spot;
	
	if (RacePRI(P.PlayerReplicationInfo).CurrentCheckpoint != None)
	{
		NewRot = RacePRI(P.PlayerReplicationInfo).CurrentCheckpoint.ResetActor.Rotation;
		NewLoc = RacePRI(P.PlayerReplicationInfo).CurrentCheckpoint.ResetActor.Location;
	}
	
	else
	{
		foreach AllActors(class'PlayerStart', Spot)
		{
			if (P.PlayerReplicationInfo.Team.TeamIndex != Spot.TeamNumber)
				continue;
			NewLoc = Spot.Location;
			NewRot = Spot.Rotation;
			break;
		}
	}

	NewLoc.Z += 80;

	if (Vehicle(P) != None)
		P.SetPhysics(PHYS_None);
	
	P.SetLocation(NewLoc);
	P.SetRotation(NewRot);

	if (Vehicle(P) != None)
		P.SetPhysics(PHYS_Karma);
	else
		P.Controller.SetRotation(NewRot);
}

// Used to notify Checkpoints about a change in objective.
function UpdateObjectiveProgression( GameObjective DisabledObjective )
{
	local GameObjective	GO;
	local bool			bIncPriority, bObjPriority;
	local byte			CurrentProgressIndex, BackupProgressIndex;

	CurrentProgressIndex = ASGameReplicationInfo(GameReplicationInfo).ObjectiveProgress;

	BackupProgressIndex = CurrentProgressIndex;
	bIncPriority		= true;

	for ( GO=Teams[0].AI.Objectives; GO!=None; GO=GO.NextObjective )
	{
		// Check objective progression...
		if ( (CurrentProgressIndex == GO.ObjectivePriority) && !GO.bOptionalObjective )
		{
			// Prioritization is relevant, we found at least one objective matching...
			bObjPriority = true;

			if ( GO.IsActive() )
			{
				// There is at least one Objective with current priority left to disable...
				bIncPriority = false;
				break;
			}
		}
	}

	// Objective Prioritization is relevant and all current priority objectives are disabled ?
	// So increase progress index...
	if ( bObjPriority && bIncPriority )
		CurrentProgressIndex++;

	// Update progress...
	if ( CurrentProgressIndex != BackupProgressIndex )
		ASGameReplicationInfo(GameReplicationInfo).ObjectiveProgress++;

	HighlightCurrentPhysicalObjectives();

	// Update Current Objective
	for ( GO=Teams[0].AI.Objectives; GO!=None; GO=GO.NextObjective )
	{
		if ( (ASGameReplicationInfo(GameReplicationInfo).ObjectiveProgress == GO.ObjectivePriority)
			&& !GO.bDisabled && !GO.bOptionalObjective )
		{
			CurrentObjective = GO;

			if ( !DisabledObjective.bAnnounceNextObjective || (CurrentProgressIndex == BackupProgressIndex
				&& GO.Announcer_ObjectiveInfo == DisabledObjective.Announcer_ObjectiveInfo
				&& !DisabledObjective.bOptionalObjective) )
				break;

			// Announce Next Objective...
			if ( IsPlaying() )
			{
				AnnounceNextObjective( GO );
				ModifyCheckpoints(GO.Tag, DisabledObjective.Tag);
				return;
			}
		}
	}
	if ( CurrentObjective != None && IsPlaying() )
		QueueAnnouncerSound( '', 1, 255,, 200 );
		
	ModifyCheckpoints(GO.Tag, DisabledObjective.Tag);
}

function Killed( Controller Killer, Controller Killed, Pawn KilledPawn, class<DamageType> damageType )
{
	if (PlayerController(Killed) != None)
	{
		if (RacePRI(Killed.PlayerReplicationInfo) != None)
			RacePRI(Killed.PlayerReplicationInfo).CurrentCheckpoint = None;
	}
	Super.Killed(Killer, Killed, KilledPawn, DamageType);
}

//===========================================================================
// Map end voting
//===========================================================================

function bool OpenMapEndVoting(PlayerController PC)
{
	log("LDGRace: Opening map end voting.");
	VoteProcessTime = Level.TimeSeconds + 15; //Prevent ninja "Yes"
	RaceGameReplicationInfo(GameReplicationInfo).bMapVoteEnd = True;
	return true;
}

function NotifyMapEndVoted(PlayerController PC, byte Vote)
{
	local int i;
	local MapEndVote M;
	
	if (!IsInState('MatchInProgress') || !RaceGameReplicationInfo(GameReplicationInfo).bMapVoteEnd)
		return;
	
	for(i=0;i < MapEndVoters.Length && PC != MapEndVoters[i].thePlayer; i++);
	
	if (i == MapEndVoters.Length)
	{
		M.thePlayer = PC;
		M.Vote = Vote;
		MapEndVoters[MapEndVoters.Length] = M;
		RaceGameReplicationInfo(GameReplicationInfo).Votes[Vote]++;
		Broadcast(self, PC.PlayerReplicationInfo.PlayerName@"votes to"@eval(bool(Vote), "end the map.", "continue playing."));
	}
	
	else
	{
		if (Vote != MapEndVoters[i].Vote)
		{
			MapEndVoters[i].Vote = Vote;
			RaceGameReplicationInfo(GameReplicationInfo).Votes[Vote]++;
			RaceGameReplicationInfo(GameReplicationInfo).Votes[Vote ^ 1]--;
		}
	}
}

State MatchInProgress
{
	function Timer()
	{
		Super.Timer();
		
		if (RaceGameReplicationInfo(GameReplicationInfo).bMapVoteEnd && Level.TimeSeconds > VoteProcessTime)
			CheckMapVoteEnd();
		if (bManualCheckEndGame && Level.TimeSeconds > NextCheckEndGameTime)
			CheckForWaiters();
	}
}

function CheckMapVoteEnd()
{
	//Since it's a given that some noobs won't vote, unplaced votes count for 1/2 towards Wait.
	//If no waiters vote, 33% of players can force the map off.
	if ((Level.NetMode == NM_Standalone || NumPlayers > 2) && Level.TimeSeconds > VoteProcessTime)
	{
		if (RaceGameReplicationInfo(GameReplicationInfo).Votes[1] > RaceGameReplicationInfo(GameReplicationInfo).Votes[0] + ((NumPlayers - MapEndVoters.Length) / 2))
		{
			RaceGameReplicationInfo(GameReplicationInfo).bMapVoteEnd = False;
			
			Broadcast(self, "Vote to end the map passed. Timer has been set to one minute.");
			
			//never increase the round time
			if (RoundTimeLimit * 60 + MapTimeExtensions - 60 > 0) 
			{
				RemainingTime = (RoundTimeLimit + ResetTimeDelay + 1) * 60 * (MaxRounds + 2)  
				+ PracticeTimeLimit 
				- ((RoundTimeLimit * 60) + MapTimeExtensions - 60);

				GameReplicationInfo.RemainingTime = RemainingTime;
				GameReplicationInfo.RemainingMinute = GameReplicationInfo.RemainingTime;
			}
		}
	}
}

//===========================================================================
// Check distance between all players and current game objective
// If someone's closer than required distance - end the map
//===========================================================================
function CheckForWaiters()
{
	local vector Dist;
	local Controller C;
	
	NextCheckEndGameTime = Level.TimeSeconds + 10;
	
	for (C = Level.ControllerList; C != None; C = C.NextController)
	{
		if (Vehicle(C.Pawn) == None)
			continue;
		Dist = C.Pawn.Location - CurrentObjective.Location;
		if (Abs(Dist.Z) > 256 || VSize(Dist) > 3400 || !FastTrace(C.Pawn.Location, CurrentObjective.Location))
			continue;
		OpenMapEndVoting(PlayerController(C));
		bManualCheckEndGame = False;
		break;			
	}
}
function bool BecomeSpectator(PlayerController P)
{
	local int i;
	
	if (!Super.BecomeSpectator(P))
		return false;
		
	for(i=0;i < MapEndVoters.Length && P != MapEndVoters[i].thePlayer; i++);
	
	if (i < MapEndVoters.Length)
	{
		RaceGameReplicationInfo(GameReplicationInfo).Votes[MapEndVoters[i].Vote]--;
		MapEndVoters.Remove(i, 0);
	}
	
	return true;
}
	
	
function Logout(Controller Exiting)
{
	local int i;

	for(i=0;i < MapEndVoters.Length && Exiting != MapEndVoters[i].thePlayer; i++);
	
	if (i < MapEndVoters.Length)
	{
		RaceGameReplicationInfo(GameReplicationInfo).Votes[MapEndVoters[i].Vote]--;
		MapEndVoters.Remove(i, 0);
	}
	
	super.Logout(Exiting);
}


function BroadCast_AssaultRole_Message( PlayerController C )
{	
	if ( !GameReplicationInfo.bMatchHasBegun || !IsPlaying() || bGameEnded || bWaitingToStartMatch )
		return;
		
	C.ReceiveLocalizedMessage( class'Message_RaceTeamRole', 0, C.PlayerReplicationInfo );

}

event InitGame( string Options, out string Error )
{
	local bool bNoRandTeams;
	local bool bRedAttacksFirst;
	local LDGNoRandomTeams RandTeams;
	
  Super(TeamGame).InitGame(Options,Error);
  
  RoundTimeLimit = Max(0,GetIntOption(Options,"RoundTimeLimit",RoundTimeLimit));
  PracticeTimeLimit = Max(0,GetIntOption(Options,"PracticeTimeLimit",PracticeTimeLimit));
  RoundLimit = Max(0,GetIntOption(Options,"RoundLimit",RoundLimit));
  MaxRounds = RoundLimit;
  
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

function InitGameReplicationInfo()
{
	super(xTeamGame).InitGameReplicationInfo();
	ASGameReplicationInfo(GameReplicationInfo).MaxRounds = RoundLimit;
}

function EndRound(ERER_Reason RoundEndReason, Pawn Instigator, String Reason)
{
	local int					ScoringTeam;
	local PlayerReplicationInfo	PRI;
	local PlayerController		PC;
	local Controller			C, NextC;
	local GameObjective			ObjectiveFocus;
	local bool					bObjectiveHasEndCam, bSuccessfulAttack;

	// Ignore EndRound during reset countdown
	if ( !IsPlaying() || ResetCountDown > 0 )
		return;

	log("ASGameInfo::EndRound - Reason:"@Reason);

	// Find real round end instigator
	if ( RoundEndReason == ERER_AttackersWin && LastDisabledObjective != None && LastDisabledObjective.DisabledBy != None )
		PRI = LastDisabledObjective.DisabledBy;
	else if ( Instigator != None )
		PRI = Instigator.PlayerReplicationInfo;

	ObjectiveFocus = GetCurrentObjective();
	SuccessfulAssaultTimeLimit = 0;

	if ( IsPracticeRound() )
	{
		ASGameReplicationInfo(GameReplicationInfo).RoundWinner = ERW_PracticeRoundEnded;
		ASGameReplicationInfo(GameReplicationInfo).RoundOverTime = ASGameReplicationInfo(GameReplicationInfo).RoundTimeLimit - ASGameReplicationInfo(GameReplicationInfo).RoundStartTime + RemainingTime;
	}
	else
	{
			// Reward player who instigated the win!
			if ( PRI != None && PRI.IsA('ASPlayerReplicationInfo') )
			{
				ASPlayerReplicationInfo(PRI).DisabledFinalObjective++;
				//log("EndRound Trophy given to" @ PRI.Owner.GetHumanReadableName() );
				GameEvent("EndRound_Trophy", "", PRI);
			}

			//ScoringTeam = CurrentAttackingTeam;
			bSuccessfulAttack = true;
			GameEvent("AS_attackers_win", ""$ScoringTeam, PRI);

		AnnounceScore( GetPairOfRoundWinner() );
			SetPairOfRoundWinner();
	}

	TriggerEvent('EndRound', Self, Instigator);

	// Play End of Round cinematic...
	if ( bSuccessfulAttack && EndCinematic != None )
	{
		EndCinematic.Trigger( Self, None );
		return;
	}

	// If failed to attack display current objective, otherwise, display last disabled (=final one)
	if ( ObjectiveFocus == None && LastDisabledObjective != None )
		ObjectiveFocus = LastDisabledObjective;

	if ( ObjectiveFocus != None )
	{
		ObjectiveFocus.bAlwaysRelevant = true;
		if ( ObjectiveFocus.EndCamera != None && ASCinematic_Camera(ObjectiveFocus.EndCamera) != None )
			bObjectiveHasEndCam = true;

		C = Level.ControllerList;
		while ( C != None  )
		{
			NextC = C.NextController;
			if ( C.PlayerReplicationInfo != None && !C.PlayerReplicationInfo.bOnlySpectator )
			{
				PC = PlayerController(C);
				if ( PC != None )
				{
					if ( bObjectiveHasEndCam )	// Objective has a special End Cam setup...
						ASCinematic_Camera(ObjectiveFocus.EndCamera).ViewFixedObjective( PC, ObjectiveFocus );
					else						// Otherwise, just spectate objective in behindview/freecam
					{
						PC.ClientSetViewTarget( ObjectiveFocus );
						PC.SetViewTarget( ObjectiveFocus );
					}
					PC.ClientRoundEnded();
				}
				C.RoundHasEnded();
			}
			C = NextC;
		}
	}
	else
		log("ASGameInfo::EndRound ObjectiveFocus == None !!!!!!!!!");

	// If it isn't the practice round we always want to end the game.
	if ( !IsPracticeRound()  )
	{
		// need to override DeathMatch::EndGame because it's not supporting Reason="roundlimit"
		super(GameInfo).EndGame(None, "roundlimit");

		if ( bGameEnded )
            GotoState('MatchOver');

		return;
	}

	QueueAnnouncerSound( NewRoundSound, 1, 255 );
	ResetCountDown = ResetTimeDelay+1;
}

state MPOutroCinematic
{
	event SceneEnded( SceneManager SM, Actor Other )
	{
		GotoState('MatchInProgress');
	}

	function BeginState()
	{
		local Controller		C, NextC;
		local PlayerController	PC;

		C = Level.ControllerList;

		// Set all players to RoundEnded state...
		while ( C != None  )
		{
			NextC = C.NextController;
			if ( C.PlayerReplicationInfo != None && !C.PlayerReplicationInfo.bOnlySpectator )
			{
				PC = PlayerController(C);
				if ( PC != None )
					PC.ClientRoundEnded();
				C.RoundHasEnded();
			}
			C = NextC;
		}
	}

	function bool PlayerCanRestartGame( PlayerController aPlayer )
	{
		return false;
	}

	function EndState()
	{
		// if RoundLimit reached, END GAME
		if ( !IsPracticeRound() )
		{
			// need to override DeathMatch::EndGame because it's not supporting Reason="roundlimit"
			Super(GameInfo).EndGame(None, "roundlimit");

			if ( bGameEnded )
				GotoState('MatchOver');

			return;
		}

		ResetCountDown = ResetTimeDelay+1;
		QueueAnnouncerSound( NewRoundSound, 1, 255 );
	}
}

function FindNewObjectives(GameObjective DisabledObjective)
{
	local bool bNewSpawnArea;
	
	if ( !bGameEnded ) // Objective has just been disabled, allow respawn back to base
	{		
		if (DisabledObjective.IsA('LDGRaceProxObjective'))
			bNewSpawnArea = LDGRaceProxObjective(DisabledObjective).bAllowRespawnToBase;
		else if (DisabledObjective.IsA('LDGRaceDestroyableObjective_SM'))
			bNewSpawnArea = LDGRaceDestroyableObjective_SM(DisabledObjective).bAllowRespawnToBase;
		else if (DisabledObjective.IsA('LDGTriggeredObjective'))
			bNewSpawnArea = LDGTriggeredObjective(DisabledObjective).bAllowRespawnToBase;
		else
			bNewSpawnArea = true;
		
		if (bNewSpawnArea)
		{
			NewSpawnAreaEnabled(false);
			NewSpawnAreaEnabled(true);
		}
	}

	super.FindNewObjectives( DisabledObjective );
}

function ObjectiveDisabled( GameObjective DisabledObjective )
{
	local int			ForcedScore;
	local int			ObjectiveDisabledTime;
	local Controller	C;

	ObjectiveDisabledTime = RoundStartTime - RemainingTime;
	DisabledObjective.ObjectiveDisabledTime = ObjectiveDisabledTime;
    if ( IsPlaying() && DisabledObjective.DisabledBy != None )
    {
		ForcedScore = DisabledObjective.Score;

		/* AwardAssaultScore can change DisabledBy, to award the Trophy to another player */
		if (ForcedScore > 0)
		{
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

function ScoreObjective( PlayerReplicationInfo Scorer, float Score )
{
	local int TeamNum;
	
	if (Scorer != None)
	{	
		TeamNum = Controller(Scorer.Owner).GetTeamNum();
		log ("Objective disabled. Team number of disabler was "$TeamNum);
		Super.ScoreObjective(Scorer, Score);
		Teams[TeamNum].Score += Score;
	}
	else
		log ("An admin disabled objective. What an abuse.");
}

function SetPairOfRoundWinner()
{
	local byte WinningTeam;

	WinningTeam = GetPairOfRoundWinner();
	if ( WinningTeam < 2 )
	{
		//Teams[WinningTeam].Score += 1.0;
		//Teams[WinningTeam].NetUpdateTime = Level.TimeSeconds - 1;
		TeamScoreEvent(WinningTeam, 1, "pair_of_round_winner");
	}
}

/* Called when both teams have attacked in a row, and returns the winner */
function byte GetPairOfRoundWinner()
{
	if ( Teams[0].Score > Teams[1].Score)
	{
		ASGameReplicationInfo(GameReplicationInfo).RoundWinner = ERW_RedMoreObjectives;
		return 0;
	}
	else if ( Teams[0].Score < Teams[1].Score )
	{
		ASGameReplicationInfo(GameReplicationInfo).RoundWinner = ERW_BlueMoreObjectives;
		return 1;
	}
	else
	{
		ASGameReplicationInfo(GameReplicationInfo).RoundWinner = ERW_Draw;
		return 255;
	}
}

function AnnounceScore( int ScoringTeam )
{
	//not used in race
}

function AnnounceNextObjective( GameObjective NewObjective )
{
	if ( !IsPlaying() )
		return;

	// Attackers
	if ( NewObjective.Announcer_ObjectiveInfo == None )
	{
		QueueAnnouncerSound( '', 0, 0, AP_NoDuplicates, 200 );
		QueueAnnouncerSound( '', 1, 0, AP_NoDuplicates, 200 );
	}
	else
	{
		QueueAnnouncerSound( NewObjective.Announcer_ObjectiveInfo.Name, 0, 0, AP_NoDuplicates, 200 );
		QueueAnnouncerSound( NewObjective.Announcer_ObjectiveInfo.Name, 1, 0, AP_NoDuplicates, 200 );
	}

}

function ShowPathTo(PlayerController P, int TeamNum)
{
	local GameObjective			G, Best;
	local class<WillowWhisp>	WWclass;
	local ASGameReplicationInfo	ASGRI;

	ASGRI = ASGamereplicationInfo(GameReplicationInfo);

	Best = GetCurrentObjective();
	if ( Best == None || !Best.IsActive() )
	{
		for ( G=Teams[0].AI.Objectives; G!=None; G=G.NextObjective )
			if ( !G.bOptionalObjective && CheckObjectivePriority( G ) )
			{
				Best = G;
				break;
			}
	}

	if ( Best != None )
	{
		// Spawn Willow Whisp
		if ( P.FindPathToward(Best, false) != None )
		{
			WWclass = class<WillowWhisp>(DynamicLoadObject(PathWhisps[Best.DefenderTeamIndex], class'Class'));
			Spawn(WWclass, P,, P.Pawn.Location);
		}

		if ( TeamNum != 255 && IsPlaying() )
		{
			// Announce objective
			if ( P.GetTeamNum() == 0 || P.GetTeamNum() == 1 )
			{
				// Attacker
				if ( Best.Announcer_ObjectiveInfo == None )
					P.QueueAnnouncement( '', 1, AP_NoDuplicates, 201 );
				else
					P.QueueAnnouncement( Best.Announcer_ObjectiveInfo.Name, 1, AP_NoDuplicates, 201 );
			}
			else
				P.QueueAnnouncement( '', 1, AP_NoDuplicates, 201 );
		}
	}
}


function PlayEndOfMatchMessage()
{
	local controller C;

		for ( C = Level.ControllerList; C != None; C = C.NextController )
		{
			if ( C.IsA('PlayerController') )
			{
				if ( Teams[1].Score > Teams[0].Score )
					PlayerController(C).QueueAnnouncement(EndGameSoundName[1], 1);	// Blue teams wins
				else if ( Teams[1].Score < Teams[0].Score )
					PlayerController(C).QueueAnnouncement(EndGameSoundName[0], 1);	// Red team wins
				else
					PlayerController(C).QueueAnnouncement(DrawGameSound, 1);	// Draw Game
			}
		}
}

function bool CriticalPlayer(Controller Other)
{
	return false;
}

defaultproperties
{
	GameReplicationInfoClass=class'RaceGameReplicationInfo'
	RoundTimeLimit=15
	ScoreBoardType="LDGGamePublic.LDG_ScoreBoard_Race"
	HUDType="LDGGamePublic.LDG_Hud_Race"
	MapListType="LDGGamePublic.LDGRaceMapList"
	MapPrefix="RACE"
	GameName="LDG Racing"
	MutatorClass="LDGGamePublic.LDGRaceMutator"
	Description="A modification of the Assault gametype to accomodate race maps."
	Acronym="RACE"
}
