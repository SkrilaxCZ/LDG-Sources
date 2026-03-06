class NitroRVMegafun extends NitroRVMulti;

defaultproperties
{
	RanOverDamageType=class'DamTypeNitroRVMegafunRoadkill'
	CrushedDamageType=class'DamTypeNitroRVMegafunPancake'
	
	DriverWeapons[0]=(WeaponClass=Class'NitroRVEnergyGun',WeaponBone="ChainGunAttachment")
	DriverWeapons[1]=(WeaponClass=Class'NitroRVMegafunEMPGun',WeaponBone="ChainGunAttachment")
	DriverWeapons[2]=(WeaponClass=Class'NitroRVMegafunShockGun',WeaponBone="ChainGunAttachment")
	DriverWeapons[3]=(WeaponClass=Class'NitroRVMegafunPlasmaGun',WeaponBone="ChainGunAttachment")
	DriverWeapons[4]=(WeaponClass=Class'NitroRVMegafunWebLauncher',WeaponBone="ChainGunAttachment")
	
	WeaponSwitchSoundList(2)=Sound'WeaponSounds.SwitchToShockRifle'
	WeaponSwitchSoundList(3)=Sound'WeaponSounds.SwitchToLinkGun'
	WeaponSwitchSoundList(4)=Sound'NewWeaponSounds.NewLinkSelect'
		
	WeaponMessageClass=class'NitroRVMegafunSwitchMessage'
	
	VehicleNameString="Megafun Scorpion"
	VehiclePositionString="in a Megafun Scorpion"
}