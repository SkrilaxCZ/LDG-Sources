class ShieldOnlyGun extends ShieldGun;

var bool bPrimaryFireUnlocked;
var float InvalidFireTime;

replication
{
	reliable if (Role == ROLE_Authority)
		ClientUnlockPrimary;
}

simulated function PostBeginPlay()
{
	bShowChargingBar = false;
	Super.PostBeginPlay();
}

simulated function bool ReadyToFire(int Mode)
{
	if (!bPrimaryFireUnlocked && Mode == 0)
	{
		if (Pawn(Owner).Controller.IsA('PlayerController') && Level.TimeSeconds > InvalidFireTime + 1)
		{
			PlayerController(Pawn(Owner).Controller).ReceiveLocalizedMessage(class'ShieldOnlyGunInvalidFireMessage', 0);
			InvalidFireTime = Level.TimeSeconds;
		}
		return false;
	}
	
	return Super.ReadyToFire(Mode);
}

//HACK
function Tick(float DeltaTime)
{
	if (bPrimaryFireUnlocked)
	{
		if (Pawn(Owner) != None && ASPlayerReplicationInfo(Pawn(Owner).PlayerReplicationInfo) != None)
			ASPlayerReplicationInfo(Pawn(Owner).PlayerReplicationInfo).bTeleportToSpawnArea = false;
	}
}

function UnlockPrimary()
{
	if (bPrimaryFireUnlocked)
		return;
		
	bPrimaryFireUnlocked = true;
	bShowChargingBar = true;
	ItemName = "Shield Gun";
	ClientUnlockPrimary();
}

//Weapon cannot be dropped and picked up, so bother only with owning client
simulated function ClientUnlockPrimary()
{
	bPrimaryFireUnlocked = true;
	bShowChargingBar = true;
	ItemName = "Shield Gun";
}

defaultproperties
{
	bPrimaryFireUnlocked=false
	ItemName="Shield Only Gun"
}