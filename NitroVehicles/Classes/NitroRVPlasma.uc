class NitroRVPlasma extends NitroRV;

static function StaticPrecache(LevelInfo L)
{
	L.AddPrecacheMaterial( material'PowerPulseShader' );
	L.AddPrecacheMaterial( material'PowerPulseShaderRed' );
	L.AddPrecacheMaterial( material'PowerPulseShaderBlue' );
	

	L.AddPrecacheMaterial( Material'ExplosionTex.Framed.exp7_frames' );			// Explosion Effect
	L.AddPrecacheMaterial( Material'EpicParticles.Flares.SoftFlare' );
	L.AddPrecacheMaterial( Material'AW-2004Particles.Fire.MuchSmoke2t' );
	L.AddPrecacheMaterial( Material'AS_FX_TX.Trails.Trail_red' );
	L.AddPrecacheMaterial( Material'ExplosionTex.Framed.exp1_frames' );
	L.AddPrecacheMaterial( Material'EmitterTextures.MultiFrame.rockchunks02' );

	L.AddPrecacheMaterial( Texture'AS_FX_TX.Flares.Laser_Flare' );	// Fire Effect
	L.AddPrecacheMaterial( Texture'EpicParticles.Smoke.StellarFog1aw' );
	L.AddPrecacheStaticMesh( StaticMesh'AS_Weapons_SM.Projectiles.Skaarj_Energy' );

	
	L.AddPrecacheStaticMesh( StaticMesh'WeaponStaticMesh.Shield' );
	L.AddPrecacheMaterial( Material'XEffectMat.RedShell' );
	L.AddPrecacheMaterial( Material'XEffectMat.BlueShell' );

  Super.StaticPrecache( L );
}


simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial( material'PowerPulseShader' );
	Level.AddPrecacheMaterial( material'PowerPulseShaderRed' );
	Level.AddPrecacheMaterial( material'PowerPulseShaderBlue' );
	Level.AddPrecacheMaterial( material'PowerPulseShaderYellow' );
	
	Level.AddPrecacheMaterial( Material'XEffectMat.RedShell' );
	Level.AddPrecacheMaterial( Material'XEffectMat.BlueShell' );

	Level.AddPrecacheMaterial( Material'ExplosionTex.Framed.exp7_frames' );			// Explosion Effect
	Level.AddPrecacheMaterial( Material'EpicParticles.Flares.SoftFlare' );
	Level.AddPrecacheMaterial( Material'AW-2004Particles.Fire.MuchSmoke2t' );
	Level.AddPrecacheMaterial( Material'AS_FX_TX.Trails.Trail_red' );
	Level.AddPrecacheMaterial( Material'ExplosionTex.Framed.exp1_frames' );
	Level.AddPrecacheMaterial( Material'EmitterTextures.MultiFrame.rockchunks02' );

	Level.AddPrecacheMaterial( Texture'AS_FX_TX.Flares.Laser_Flare' );	// Fire Effect
	Level.AddPrecacheMaterial( Texture'EpicParticles.Smoke.StellarFog1aw' );

	Super.UpdatePrecacheMaterials();
}

defaultproperties
{
	RanOverDamageType=class'DamTypeNitroRVPlasmaRoadkill'
	CrushedDamageType=class'DamTypeNitroRVPlasmaPancake'
	
	DriverWeapons[0]=(WeaponClass=Class'NitroRVPlasmaGun',WeaponBone="ChainGunAttachment")
	VehicleNameString="Plasma NitroScorpion"
	VehiclePositionString="in a Plasma NitroScorpion"
}