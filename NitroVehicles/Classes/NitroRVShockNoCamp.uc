class NitroRVShockNoCamp extends NitroRVShockRS;

function TakeDamage(int Damage, Pawn instigatedBy, Vector Hitlocation, Vector Momentum, class<DamageType> DamageType)
{
	if (bShielded && DamageType == class'DamTypeNitroRVShock')
	{
		//immune aganist that when shielded
		PlaySound(sound'WeaponSounds.ArmorHit', SLOT_Pain,2*TransientSoundVolume,,400);
	}
	else
		Super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
}

defaultproperties
{
	RanOverDamageType=class'DamTypeNitroRVShockNoCampRoadkill'
	CrushedDamageType=class'DamTypeNitroRVShockNoCampPancake'
	
	NitroMinVelToCharge=600
	DriverWeapons[0]=(WeaponClass=Class'NitroRVShockGunNoCamp',WeaponBone="ChainGunAttachment")
	VehicleNotes[1]="Firing weapon costs nitro."
	VehicleNameString="AntiCamp Shock NitroScorpion"
	VehiclePositionString="in an AntiCamp Shock NitroScorpion"
	ShieldsLeft=5
	RepairsLeft=5
	ShieldDuration=8
}