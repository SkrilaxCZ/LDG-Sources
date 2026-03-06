class NitroPRVx extends NitroPRV;

/* Fucking teamkillers */
function TakeDamage(int Damage, Pawn instigatedBy, Vector Hitlocation, Vector Momentum, class<DamageType> DamageType)
{
	if (ClassIsChildOf(DamageType, class'DamTypeChargingBeam') && ( (instigatedBy != None) && Level.Game.bTeamGame && (GetTeamNum() == instigatedBy.GetTeamNum()) ) )
		Momentum = vect(0.0, 0.0, 0.0);
	
	Super.TakeDamage(Damage, instigatedBy, Hitlocation, Momentum, DamageType);
}

function SlapDriver(Pawn Slapper)
{
	local Pawn MyDriver;

	if (Driver != None)
	{
		MyDriver = Driver;
		KDriverLeave(false);
		MyDriver.PlaySound(Sound'NitroVehicles_rc.Slap',SLOT_Interact,100.0,,500.0);
		MyDriver.SetDelayedDamageInstigatorController(Slapper.Controller);
		MyDriver.TakeDamage(10,Slapper,MyDriver.Location + vect(0.00,0.00,1.00) * (2 * FRand() - 1) * MyDriver.CollisionHeight,Normal(VRand() + vect(0.00,0.00,1.10)) * 150000, class'DamTypeNitroSlap');
	}
}

defaultproperties
{
	Health=1000
	HealthMax=1000
	
	RanOverDamageType=class'DamTypeNitroPRVxRoadkill'
	CrushedDamageType=class'DamTypeNitroPRVxPancake'
	
	WheelScaleModifier=1.3
	bAllowAirControl=True
	DrivingIdleSound=Sound'ONSVehicleSounds-S.Tank.TankEng01'
	DrivingStartUpSound=Sound'ONSVehicleSounds-S.Tank.TankStart01'
	DrivingShutDownSound=Sound'ONSVehicleSounds-S.Tank.TankStop01'
	PassengerWeapons(0)=(WeaponPawnClass=Class'NitroPRVxSideGunPawn')
	PassengerWeapons(1)=(WeaponPawnClass=Class'NitroPRVxRearGunPawn')
	VehiclePositionString="in a SoloBender"
	VehicleNameString="SoloBender"
	PlateFallbackName="SOLO"
	
	bAllowFastJump=true
	FastJumpInterval=1.0
	FastJumpForce=275000.0
}