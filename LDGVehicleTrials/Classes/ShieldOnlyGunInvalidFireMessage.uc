class ShieldOnlyGunInvalidFireMessage extends CriticalEventPlus;

var() localized string Message;
var() sound Sound;

static simulated function ClientReceive(
	PlayerController P,
	optional int Switch,
	optional PlayerReplicationInfo RelatedPRI_1,
	optional PlayerReplicationInfo RelatedPRI_2,
	optional Object OptionalObject
	)
{
	Super.ClientReceive(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);

	P.ClientPlaySound(default.Sound);
}


static function string GetString(
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1,
    optional PlayerReplicationInfo RelatedPRI_2,
    optional Object OptionalObject
    )
{
	return default.Message;
}

defaultproperties
{
	Message="Can Shield Only"
	Sound=Sound'ONSVehicleSounds-S.ShieldHit'
	bIsConsoleMessage=False
	DrawColor=(R=255,G=0,B=0,A=255)
}