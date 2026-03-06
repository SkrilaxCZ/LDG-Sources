class NitroRVShock extends NitroRV;

static function StaticPrecache(LevelInfo L)
{
	L.AddPrecacheMaterial(Material'AW-2004Particles.Fire.SmokeFragment');
	L.AddPrecacheMaterial(Material'AW-2004Particles.Fire.NapalmSpot');
	L.AddPrecacheMaterial(Material'AW-2004Particles.Energy.ElecPanelsP');
	L.AddPrecacheMaterial(Material'AW-2004Particles.Energy.ElecPanels');
	L.AddPrecacheMaterial(Material'ExplosionTex.Framed.exp2_framesP');
	L.AddPrecacheMaterial(Material'ONSInterface-TX.tankBarrelAligned');
	L.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockTankEffectCore2');
	L.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockTankEffectSwirl');
	L.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockBallTrail');
	L.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockTankEffectCore2a');
	L.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockRingTex');
	L.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockTankEffectCore');
	L.AddPrecacheMaterial(Material'AW-2004Particles.Energy.SmoothRing');
	L.AddPrecacheMaterial(Material'AW-2004Particles.Fire.Ripples1P');
	L.AddPrecacheMaterial(Material'AW-2004Particles.Fire.Ripples2P');
	L.AddPrecacheMaterial(Material'AW-2004Particles.Weapons.BoloBlob');
	L.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ElectricShockTexG');
	L.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ElectricShockTexG2');
	L.AddPrecacheMaterial(Material'VehicleFX.Particles.DustyCloud2');
	
	Super.StaticPrecache(L);
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Material'AW-2004Particles.Fire.SmokeFragment');
	Level.AddPrecacheMaterial(Material'AW-2004Particles.Fire.NapalmSpot');
	Level.AddPrecacheMaterial(Material'AW-2004Particles.Energy.ElecPanelsP');
	Level.AddPrecacheMaterial(Material'AW-2004Particles.Energy.ElecPanels');
	Level.AddPrecacheMaterial(Material'ExplosionTex.Framed.exp2_framesP');
	Level.AddPrecacheMaterial(Material'ONSInterface-TX.tankBarrelAligned');
	Level.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockTankEffectCore2');
	Level.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockTankEffectSwirl');
	Level.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockBallTrail');
	Level.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockTankEffectCore2a');
	Level.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockRingTex');
	Level.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ShockTankEffectCore');
	Level.AddPrecacheMaterial(Material'AW-2004Particles.Energy.SmoothRing');
	Level.AddPrecacheMaterial(Material'AW-2004Particles.Fire.Ripples1P');
	Level.AddPrecacheMaterial(Material'AW-2004Particles.Fire.Ripples2P');
	Level.AddPrecacheMaterial(Material'AW-2004Particles.Weapons.BoloBlob');
	Level.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ElectricShockTexG');
	Level.AddPrecacheMaterial(Material'AW-2k4XP.Weapons.ElectricShockTexG2');
	Level.AddPrecacheMaterial(Material'VehicleFX.Particles.DustyCloud2');
	
	Super.UpdatePrecacheMaterials();
 }

defaultproperties
{
	RanOverDamageType=class'DamTypeNitroRVShockRoadkill'
	CrushedDamageType=class'DamTypeNitroRVShockPancake'
	
	DriverWeapons[0]=(WeaponClass=Class'NitroRVShockGun',WeaponBone="ChainGunAttachment")
	VehicleNameString="Shock NitroScorpion"
	VehiclePositionString="in a Shock NitroScorpion"
}