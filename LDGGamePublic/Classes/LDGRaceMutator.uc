class LDGRaceMutator extends ASMutator
	HideDropDown
	CacheExempt;

function bool CheckReplacement(Actor Other, out byte bSuperRelevant)
{
	if (Controller(Other) != None)
		Controller(Other).PlayerReplicationInfoClass = class'RacePRI';
	else if (RACE_PreFinishVolume(Other) != None)
		LDGRace(Level.Game).SetMapEndVolume(RACE_PreFinishVolume(Other));
	else if (RACE_Checkpoint(Other) != None)
		LDGRace(Level.Game).AddCheckpoint(RACE_Checkpoint(Other));
	return Super.CheckReplacement(Other, bSuperRelevant);
}


function AddMutator (Mutator M)
{
	Super.AddMutator(M);
	
	if (M.IsA('LDGVehicleTrialsMutator'))
	{
		log("Got trials mutator.", 'LDGRace');
		LDGRace(Level.Game).SetTrialMap();
	}
}