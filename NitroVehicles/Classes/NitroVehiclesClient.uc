class NitroVehiclesClient extends Actor;

var class<Vehicle> ReplOldClass[50];
var class<Vehicle> ReplNewClass[50];

// This signals the mutator is enabled but vehicles are not
var bool bNoReplacement;

//client settings
var bool bClientHasVolumes;
var bool bClientInit;
var bool bClientHasInteraction;

var class<NitroVehicle> VehProfiles[10];

var NitroVehiclesInteraction MyInteraction;

var EMP_NormVehicle BaseONSEMP;

replication
{
	reliable if (bNetInitial && Role == ROLE_Authority)
		ReplOldClass, ReplNewClass, VehProfiles;
	
	reliable if (Role == ROLE_Authority)
		bNoReplacement;
}

simulated function PostNetBeginPlay()
{	
	Super.PostNetBeginPlay();
	bClientInit = true;
}

simulated function PostNetReceive()
{
	Super.PostNetReceive();
	
	if (!bClientHasVolumes)
	{
		if (ReplOldClass[0] != None &&	ReplNewClass[0] != None )
		{
			bClientHasVolumes = true;
			Log("Client received volume replacement information.");
			
			if (!bNoReplacement)
				ReplaceVolumes();
		}
	}
}

simulated function ReplaceVolumes()
{
	local BlockingVolume BV;
	local int i, j;	
		
	//replace blocked volumes classes on the client as well
	foreach AllActors(class'BlockingVolume', BV)
	{
		i = 0;
		while (ReplOldClass[i] != None && ReplOldClass[i] != class'Vehicle')
		{
			for (j = 0; j < BV.BlockedClasses.Length; j++)
			{
				if (BV.BlockedClasses[j] == ReplOldClass[i])
					BV.BlockedClasses[j] = ReplNewClass[i];
			}
				
			i++;
		}
	}
}

simulated function Tick(float DeltaTime)
{
	local PlayerController PC;
	local int i;
	
	if (Level.NetMode == NM_DedicatedServer || bClientHasInteraction)
	{
		Disable('Tick');
		return;
	}
	
	if (!bClientInit)
		return;
	
	PC = Level.GetLocalPlayerController();
	
	if (PC != None)
	{
		MyInteraction = NitroVehiclesInteraction(PC.Player.InteractionMaster.AddInteraction(string(class'NitroVehiclesInteraction'), PC.Player));
		
		for (i = 0; i < 10; i++)
			MyInteraction.VehProfiles[i] = VehProfiles[i];
			
		bClientHasInteraction = true;
		Disable('Tick');
		return;
	}
}

defaultproperties
{
	bNetNotify=true
	
	bHidden=true
	// Default bNoReplacement to true. Replication will signal if we need to replace
	bNoReplacement=true
	
	bClientInit=false
	bClientHasInteraction=false
	bClientHasVolumes=false
	
	bOnlyDirtyReplication=true
	bSkipActorPropertyReplication=true
	bAlwaysRelevant=True
	
	RemoteRole=ROLE_SimulatedProxy
	NetUpdateFrequency=5
	
	VehProfiles[0]=class'NitroRV'
	VehProfiles[1]=class'NitroPRV'
	VehProfiles[2]=class'NitroHybridBender'
	VehProfiles[3]=class'NitroSPMA'
}
