class NitroVehiclesNoCampMessage extends CriticalEventPlus;

var localized string NoCampMessage;
var sound NoCampSound;

static simulated function ClientReceive(
	PlayerController P,
	optional int Switch,
	optional PlayerReplicationInfo RelatedPRI_1,
	optional PlayerReplicationInfo RelatedPRI_2,
	optional Object OptionalObject
	)
{
	Super.ClientReceive(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);

	P.ClientPlaySound(default.NoCampSound);
}


static function string GetString(
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1,
    optional PlayerReplicationInfo RelatedPRI_2,
    optional Object OptionalObject
    )
{
	return default.NoCampMessage;
}

defaultproperties
{
	NoCampMessage="Not enough nitro to fire."
	NoCampSound=Sound'ONSVehicleSounds-S.ShieldHit'
	bIsConsoleMessage=false
	bIsUnique=true
	bBeep=False
	DrawColor=(R=255,G=0,B=0)
}