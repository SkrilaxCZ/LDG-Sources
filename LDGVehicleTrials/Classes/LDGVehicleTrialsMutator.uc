class LDGVehicleTrialsMutator extends Mutator
	hideCategories(Lighting,LightColor,Karma,Force,Mutator,Collision,Sound,Events)
	placeable
	HideDropDown
	CacheExempt
	config;

#exec TEXTURE IMPORT FILE=Textures\Trial.pcx NAME=S_Trial MIPS=OFF

enum ELDGTrialMode
{
	LTM_None,
	LTM_ShieldOnlyGun,
	LTM_TrialMode
};

var array<vector> ArenaSpawnersLocations;
var config array<string> AllowedVehicles;

var(LDG) const ELDGTrialMode TrialMode;
var(LDG) const string ArenaMusic;

var string ClientAllowedVehicles[50];
var int ClientAllowedVehiclesLength;

replication
{
	reliable if (bNetInitial && Role == ROLE_Authority)
		ClientAllowedVehicles;
}

function PreBeginPlay()
{
	local int i;
	
	for (i = 0; i < AllowedVehicles.Length && i < 50; i++)
		ClientAllowedVehicles[i] = AllowedVehicles[i];
		
	ClientAllowedVehiclesLength = i;	
		
	if (AllowedVehicles.Length > 50)
		AllowedVehicles.Length = 50;
	
	Super.PreBeginPlay();
}

function PostBeginPlay()
{	
	local SVehicleFactory Fctry;
	
	if (Level.Game.BaseMutator != None)
		Level.Game.BaseMutator.AddMutator(self);
	else
		Level.Game.BaseMutator = self;

	bUserAdded = false;
	
	//register arena spawners here
	foreach AllActors(class'SVehicleFactory', Fctry)
	{
		if (VehicleArenaZoneInfo(Fctry.Region.Zone) != None)
			ArenaSpawnersLocations[ArenaSpawnersLocations.Length] = Fctry.Location;
	}
	
	Super.PostBeginPlay();
}

simulated function PostNetReceive()
{
	local int i;
	
	for (i = 0; i < 50; i++)
	{
		if (ClientAllowedVehicles[i] == "")
			break;
	}
	
	ClientAllowedVehiclesLength = i;
	ClientCheckKarma();
}

function bool CheckReplacement(Actor Other, out byte bSuperRelevant)
{
	local string cls;
	local int i;
	local bool bAllowedVehicle;
	local LinkedReplicationInfo lPRI;
	local CollisionReplicationInfo cPRI;
	
	if (SVehicle(Other) != None && TrialMode == LTM_TrialMode)
	{			
		for(i = 0; i < ArenaSpawnersLocations.Length; i++)
		{			
			if (Other.Location == ArenaSpawnersLocations[i])
				return true;
		}
		
		cls = string(Other.Class);
		if (InStr(cls, ".") != -1)
			cls = Mid(cls, InStr(cls, ".") + 1);
			
		bAllowedVehicle = false;
		
		for (i = 0; i < AllowedVehicles.Length; i++)
		{
			if (cls ~= AllowedVehicles[i])
			{
				bAllowedVehicle = true;
				break;
			}
		}
		
		return bAllowedVehicle;
	}
	else if(xPawn(Other) != None && (TrialMode >= LTM_ShieldOnlyGun))
	{
		xPawn(Other).RequiredEquipment[0] = string(class'ShieldOnlyGun');
		xPawn(Other).RequiredEquipment[1] = "";
	}
	else if (PlayerReplicationInfo(Other) != None && TrialMode >= LTM_ShieldOnlyGun)
	{
		cPRI = Spawn(class'CollisionReplicationInfo', Other.Owner);		
		cPRI.ArenaMusic = ArenaMusic;
		
		if(PlayerReplicationInfo(Other).CustomReplicationInfo != None)
		{
			lPRI = PlayerReplicationInfo(Other).CustomReplicationInfo;	
			PlayerReplicationInfo(Other).CustomReplicationInfo = cPRI;
			cPRI.NextReplicationInfo = lPRI;
		}
		else
			PlayerReplicationInfo(Other).CustomReplicationInfo = cPRI;
	}
	
	return true;
}

// Unset the collision for the players too
function ModifyPlayer(Pawn Other)
{	
	local CollisionReplicationInfo cPRI;
		
	Super.ModifyPlayer(Other);
	
	if (Other.PlayerReplicationInfo == None)
		return;
	
	cPRI = class'CollisionReplicationInfo'.static.GetReplInfo(Other.PlayerReplicationInfo);
	
	if (cPRI != None)
		cPRI.SetPawn(Other);
		
	if (TrialMode == LTM_TrialMode && xPawn(Other) != None)
	{
		Other.SetCollision(true, false, false);
		
		if (cPRI != None)
			cPRI.SetBlock(false);		
	}
}

function DriverLeftVehicle(Vehicle V, Pawn P)
{	
	local ShieldOnlyGun SOG;
	local CollisionReplicationInfo cPRI;
	
	Super.DriverLeftVehicle(V, P);
	
	if (TrialMode == LTM_TrialMode && xPawn(P) != None)
	{
		SOG = ShieldOnlyGun(P.FindInventoryType(class'ShieldOnlyGun'));
		if (SOG != None && SOG.bPrimaryFireUnlocked)
			return;
		
		P.SetCollision(true, false, false);
		if (P.PlayerReplicationInfo != None)
		{
			cPRI = class'CollisionReplicationInfo'.static.GetReplInfo(P.PlayerReplicationInfo);
			if (cPRI != None)
				cPRI.SetBlock(false);
			
		}
	}
}

simulated function CheckVehicleCollision(Vehicle V)
{
	local Vehicle Other;
	local string cls;
	local int i;
	
	if (TrialMode != LTM_TrialMode)
		return;
		
	foreach DynamicActors(class'Vehicle', Other)
	{
		if (Other == V)
			continue;
		
		cls = string(Other.Class);
		if (InStr(cls, ".") != -1)
			cls = Mid(cls, InStr(cls, ".") + 1);
			
		for (i = 0; i < ClientAllowedVehiclesLength; i++)
		{
			if (cls ~= ClientAllowedVehicles[i])
			{
				V.KDisableCollision(Other);
				break;
			}
		}
	}
		
	V.SetCollision(true, false, false);
	
	V.bBlockZeroExtentTraces = false;
	V.bBlockNonZeroExtentTraces = false;
}

simulated function ClientCheckKarma()
{
	local array<Vehicle> Vehicles;
	local Vehicle Other;
	local string cls, cls2;
	local int i, j, k;
	local bool bOK, bOK2;
	
	foreach DynamicActors(class'Vehicle', Other)
	{
		i = Vehicles.Length;
		Vehicles.Length = i + 1;
		Vehicles[i] = Other;
	}
		
	for (i = 0; i < Vehicles.Length - 1; i++)
	{
		for (j = i + 1; j < Vehicles.Length; j++)
		{
			cls = string(Vehicles[i].Class);
			if (InStr(cls, ".") != -1)
				cls = Mid(cls, InStr(cls, ".") + 1);
				
			cls2 = string(Vehicles[j].Class);
			if (InStr(cls2, ".") != -1)
				cls2 = Mid(cls2, InStr(cls2, ".") + 1);
			
			bOK = false;
			bOK2 = false;
				
			for (k = 0; k < ClientAllowedVehiclesLength; k++)
			{
				if (cls ~= ClientAllowedVehicles[k])
					bOK = true;
				
				if (cls2 ~= ClientAllowedVehicles[k])
					bOK2 = true;
					
				if (bOK && bOK2)
					break;
			}
			
			if (bOK && bOK2)
				Vehicles[i].KDisableCollision(Vehicles[j]);
		}
	}
}

defaultproperties
{
	RemoteRole=ROLE_SimulatedProxy
	bAlwaysRelevant=True

	bNoDelete=true
	bNetNotify=true
	bAddToServerPackages=true
	Texture=Texture'S_Trial'
	DrawScale=10.0
}