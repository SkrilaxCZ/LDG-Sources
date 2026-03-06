//=============================================================================
// NitroRVShockGun.
//=============================================================================
class NitroRVShockGun extends ONSWeapon;

#exec OBJ LOAD FILE=..\Sounds\ONSVehicleSounds-S.uax
#exec OBJ LOAD FILE=..\Sounds\ONSBPSounds.uax

defaultProperties
{
	Mesh=Mesh'ONSWeapons-A.RVnewGun'
	RedSkin=Texture'ShockWpnSkin'
	BlueSkin=Texture'ShockWpnSkin'
	YawBone=rvGUNTurret
	YawStartConstraint=0
	YawEndConstraint=65535
	PitchBone=rvGUNbody
	PitchUpLimit=5000
	PitchDownLimit=60000
	FireInterval=2.0
	FireSoundClass=sound'ONSBPSounds.ShockTank.ShockBallFire'
	ProjectileClass=class'NitroRVShockProjectile'
	WeaponFireAttachmentBone=rvFirePoint
	bAimable=True
	EffectEmitterClass=Class'OnslaughtBP.ONSShockTankMuzzleFlash'
	AIInfo(0)=(bLeadTarget=true,bTrySplash=true,WarnTargetPct=0.75,RefireRate=0.8)
	bDoOffsetTrace=true
	CullDistance=7500.0
	DrawScale=1.20
	RelativeLocation=(X=3.00,Y=-5.00,Z=0.00)
}
