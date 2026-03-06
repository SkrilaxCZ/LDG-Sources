//=============================================================================
// NitroRVPlasmaGun.
//=============================================================================
class NitroRVPlasmaGun extends ONSWeapon;

#exec OBJ LOAD FILE=..\Sounds\ONSVehicleSounds-S.uax

defaultProperties
{
	Mesh=Mesh'ONSWeapons-A.RVnewGun'
	RedSkin=Texture'PlasmaWpnSkin'
	BlueSkin=Texture'PlasmaWpnSkin'
	YawBone=rvGUNTurret
	YawStartConstraint=0
	YawEndConstraint=65535
	PitchBone=rvGUNbody
	PitchUpLimit=5000
	PitchDownLimit=60000
	FireInterval=0.125
	DamageType=class'DamTypePRVLaser'
  DamageMin=25
  DamageMax=25
	FireForce="Laser01"
	FireSoundClass=Sound'ONSVehicleSounds-S.LaserSounds.Laser17'
	ProjectileClass=class'NitroRVPlasmaProjectile'
	WeaponFireAttachmentBone=rvFirePoint
	bAimable=True
	FlashEmitterClass=class'ONSRVWebLauncherMuzzleFlash'
	AIInfo(0)=(bLeadTarget=true,bTrySplash=true,WarnTargetPct=0.75,RefireRate=0.8)
	bDoOffsetTrace=true
	CullDistance=7500.0
	Spread=0.02
	RelativeLocation=(X=0.00,Y=-4.50,Z=0.00)
}
