class NitroVehiclesClientSettings extends Object
	config(User)
	perobjectconfig;
	
struct NVUserProfile
{
	var string ProfileName;
	var float Steering;
	var float Braking;
	var float Bouncing;
};
	
var config string ShowTabOnInitString;
	
var config Interactions.EInputKey NitroKey,NitroKey2;
var config Interactions.EInputKey RepairKey,RepairKey2;
var config Interactions.EInputKey ShieldKey,ShieldKey2;
var config Interactions.EInputKey MeepMeepKey,MeepMeepKey2;
var config bool bNitroKeyEnabled, bRepairKeyEnabled, bShieldKeyEnabled, bMeepMeepKeyEnabled;
var config bool bCheckSkidding;
var config bool bDoDaredevil;
var config bool bDrawKeys;
var config NVUserProfile VehicleProfiles[10];

defaultproperties
{
	NitroKey=IK_Shift
	RepairKey=IK_J
	ShieldKey=IK_K
	MeepMeepKey=IK_H
	
	NitroKey2=IK_None
	RepairKey2=IK_None
	ShieldKey2=IK_None
	MeepMeepKey2=IK_None
	
	bNitroKeyEnabled=true
	bRepairKeyEnabled=true
	bShieldKeyEnabled=true
	bMeepMeepKeyEnabled=true
	
	ShowTabOnInitString=""
	bCheckSkidding=true
	bDoDaredevil=true
	bDrawKeys=true
}