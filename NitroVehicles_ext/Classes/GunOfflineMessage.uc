class GunOfflineMessage extends CriticalEventPlus;

var localized string GunOfflineMessage;
var sound GunOfflineSound;

static simulated function ClientReceive(
	PlayerController P,
	optional int Switch,
	optional PlayerReplicationInfo RelatedPRI_1,
	optional PlayerReplicationInfo RelatedPRI_2,
	optional Object OptionalObject
	)
{
	Super.ClientReceive(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);

	P.ClientPlaySound(default.GunOfflineSound);
}


static function string GetString(
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1,
    optional PlayerReplicationInfo RelatedPRI_2,
    optional Object OptionalObject
    )
{
	return default.GunOfflineMessage;
}

defaultproperties
{
	GunOfflineMessage="The gun is offline (no driver)."
	GunOfflineSound=Sound'ONSVehicleSounds-S.ShieldHit'
	bIsConsoleMessage=false
	bIsUnique=true
	bBeep=False
	DrawColor=(R=255,G=0,B=0)
}