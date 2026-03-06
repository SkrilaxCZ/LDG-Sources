class NitroAtlasStinger extends NitroAtlas;

defaultproperties
{
	VehiclePositionString="in a Stinger NitroAtlas"
	VehicleNameString="Stinger NitroAtlas"
	RanOverDamageType=class'DamTypeNitroAtlasStingerRoadkill'
	CrushedDamageType=class'DamTypeNitroAtlasStingerPancake'
	ShieldImmunity=class'DamTypeNitroAtlasStinger'
	
	RepairsLeft=3
	RepairCost=40
	ShieldCost=25
	
	PassengerWeapons(0)=(WeaponPawnClass=class'NitroAtlasStingerRearGunPawn',WeaponBone="GunAttachment")
}