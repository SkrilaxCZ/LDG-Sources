class NitroVehiclesSOLShieldMessage extends CriticalEventPlus;

var localized string SOLShieldMessage;
var localized string SOLShieldMessageSg;
var localized string SOLShieldMessageErr;
var sound SOLShieldSound;

static simulated function ClientReceive(
	PlayerController P,
	optional int Switch,
	optional PlayerReplicationInfo RelatedPRI_1,
	optional PlayerReplicationInfo RelatedPRI_2,
	optional Object OptionalObject
	)
{
	Super.ClientReceive(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);

	P.ClientPlaySound(default.SOLShieldSound);
}


static function string GetString(
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1,
    optional PlayerReplicationInfo RelatedPRI_2,
    optional Object OptionalObject
    )
{
	if (Switch == 2)
		return default.SOLShieldMessageSG;
	else if (Switch > 2)
		return Repl(default.SOLShieldMessage, "%%number%%", Switch - 1);
	else
		return default.SOLShieldMessageErr;
}

defaultproperties
{
	SOLShieldMessage="Requires %%number%% passengers to enable shielding."
	SOLShieldMessageSG="Requires a passenger to enable shielding."
	SOLShieldMessageErr="Requires more passengers to enable shielding."
	SOLShieldSound=Sound'ONSVehicleSounds-S.ShieldHit'
	bIsConsoleMessage=false
	bIsUnique=true
	bBeep=False
	DrawColor=(R=255,G=0,B=0)
}