class NitroVehiclesMessage extends CriticalEventPlus;

var localized string DisabledMessage;
var localized string EnabledMessage;

static function string GetString(
    optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1,
    optional PlayerReplicationInfo RelatedPRI_2,
    optional Object OptionalObject
    )
{
	switch(Switch)
	{
		case 0:
			return default.DisabledMessage;
		case 1:
			return default.EnabledMessage;
	}
}

defaultproperties
{
	EnabledMessage="An admin enabled nitro vehicles."
	DisabledMessage="An admin disabled nitro vehicles."
	bIsConsoleMessage=false
	bIsUnique=true
	bBeep=False
	DrawColor=(R=255,G=255,B=0)
}