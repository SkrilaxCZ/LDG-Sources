//Multi-weapon scorpion
class NitroRVMulti extends NitroRV;

var int CurrentWeapon;
var float LastSwitchTime;
var bool bWeaponsInitialized;
var array<Sound> WeaponSwitchSoundList;
var class<LocalMessage> WeaponMessageClass;

replication
{
	reliable if (Role < ROLE_Authority)
		ServerChangeWeapon;
	reliable if (Role == ROLE_Authority)
		ManageSetup;
}

static function StaticPrecache(LevelInfo L)
{
	L.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinRedFB');
  L.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinBlueFB');
	L.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinGunRedFB');
  L.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinGunBlueFB');
	
	Super.StaticPrecache(L);
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinRedFB');
  Level.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinBlueFB');
  Level.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinGunRedFB');
  Level.AddPrecacheMaterial(Material'NitroVehicles_rc.SCORPION.NewSkinGunBlueFB');
	
	Super.UpdatePrecacheMaterials();
}

function ServerChangeWeapon(int WeaponToSetup)
{
	if (WeaponToSetup < 0 || WeaponToSetup >= DriverWeapons.Length)
		return;
	
	ManageSetup(WeaponToSetup);
	ChangeWeapon(WeaponToSetup);
}

simulated function PostNetBeginPlay()
{
	local int i;
	
	Super.PostNetBeginPlay();
	
	if (Role == ROLE_Authority)
	{		
		for (i = 1; i < Weapons.Length; i++)
			Weapons[i].bHidden = true;
			
		bWeaponsInitialized = true;
	}
}

simulated function TickActive(float DeltaTime)
{
	local int i;
	local rotator YawBoneAim, PitchBoneAim;
	
	Super.TickActive(DeltaTime);
	
	if (CurrentWeapon < Weapons.Length && Weapons[CurrentWeapon] != None)
	{
		YawBoneAim.Roll = 0;
		YawBoneAim.Pitch = 0;
		YawBoneAim.Yaw = -Weapons[CurrentWeapon].CurrentAim.Yaw;
		
		PitchBoneAim.Roll = 0;
		PitchBoneAim.Pitch = -Weapons[CurrentWeapon].CurrentAim.Pitch;
		PitchBoneAim.Yaw = 0;
		
		for (i = 0; i < Weapons.Length; i++)
		{
			if (Weapons[i] != None && i != CurrentWeapon)
			{
				Weapons[i].SetBoneRotation(Weapons[i].YawBone, YawBoneAim, 0, 1);
				Weapons[i].SetBoneRotation(Weapons[i].PitchBone, PitchBoneAim, 0, 1);
			}
		}
	}
}

simulated function ChangeWeapon(int WeaponToChange)
{
	SetActiveWeapon(WeaponToChange);
}

simulated function ManageSetup(int WeaponToSetup)
{
	Weapons[CurrentWeapon].bHidden = true;
	CurrentWeapon = WeaponToSetup;
	Weapons[CurrentWeapon].bHidden = false;
	
	if (PlayerController(Controller) != None)
	{
		PlayerController(Controller).ReceiveLocalizedMessage(WeaponMessageClass, WeaponToSetup);
		PlayWeaponSwitchSound(WeaponToSetup);
	}
}

simulated function PlayWeaponSwitchSound(int SoundToPlay)
{
	PlayerController(Controller).ClientPlaySound( WeaponSwitchSoundList[SoundToPlay] );
}

simulated function SwitchWeapon(byte F)
{
	//one is for quantum
	F--;
	
	if (F < 0 || F >= DriverWeapons.Length)
		return;
	
	if ((LastSwitchTime + 1 < Level.TimeSeconds) && !bWeaponIsFiring)
	{
		ServerChangeWeapon(F);
		LastSwitchTime = Level.TimeSeconds;
	}
}

simulated function PrevWeapon()
{
	if ((LastSwitchTime + 1 < Level.TimeSeconds) && !bWeaponisFiring)
	{
		if (CurrentWeapon == 0)
			ServerChangeWeapon(DriverWeapons.Length - 1);
		else
			ServerChangeWeapon(CurrentWeapon - 1);
			
		LastSwitchTime = Level.TimeSeconds;
	}
}

simulated function NextWeapon()
{
	if ((LastSwitchTime + 1 < Level.TimeSeconds) && !bWeaponIsFiring)
	{
		if (CurrentWeapon == DriverWeapons.Length - 1)
			ServerChangeWeapon(0);
		else
			ServerChangeWeapon(CurrentWeapon + 1);

		LastSwitchTime = Level.TimeSeconds;
	}
}

function KDriverEnter(Pawn P)
{
	Super.KDriverEnter(P);
	
	if (PlayerController(Controller) != None)
		PlayerController(Controller).ReceiveLocalizedMessage(WeaponMessageClass, CurrentWeapon);
}
	

defaultproperties
{
	RanOverDamageType=class'DamTypeNitroRVMultiRoadkill'
	CrushedDamageType=class'DamTypeNitroRVMultiPancake'
	
	RedSkin=FinalBlend'NitroVehicles_rc.SCORPION.NewSkinRedFB'
	BlueSkin=FinalBlend'NitroVehicles_rc.SCORPION.NewSkinBlueFB'
	
	DriverWeapons[0]=(WeaponClass=Class'NitroRVEnergyGun',WeaponBone="ChainGunAttachment")
	DriverWeapons[1]=(WeaponClass=Class'NitroRVEMPGun',WeaponBone="ChainGunAttachment")
	VehicleNameString="MultiWeapon NitroScorpion"
	VehiclePositionString="in a MultiWeapon NitroScorpion"
	
	WeaponSwitchSoundList(0)=Sound'WeaponSounds.SwitchToFlakCannon'
	WeaponSwitchSoundList(1)=Sound'WeaponSounds.SwitchToLightningGun'
	WeaponSwitchSoundList(2)=Sound'NewWeaponSounds.NewLinkSelect'
	
	WeaponMessageClass=class'NitroRVMultiSwitchMessage'
	
	VehicleNotes[1]="This Scorpion has multiple weapons."	
	VehicleNotes[2]="Firing weapons cost nitro."	
	
	bCanShield=true
	bCanRepair=true
	RepairsLeft=3
	ShieldsLeft=3
	
	ShieldDuration=10
	
	TransRatio=0.15
	ChangeUpPoint=2200
	NitroMinVelToCharge=600
}