class NitroGenericXD extends NitroGenericSD;

var float LastFireTime;

function VehicleFire(bool bWasAltFire)
{
	local vector worldUp, worldRight, worldForward;
	
	GetAxes(Rotation, worldForward, worldRight, worldUp);	
	
	if(bVehicleOnGround && Level.TimeSeconds - LastFireTime > 0.5)
	{
		KAddImpulse((0.2 * MaxJumpForce * worldForward) + (1.0 * MaxJumpForce * vect(0,0,1)), vect(0,0,0), '');
		if( JumpSound != None )
			PlaySound( JumpSound,, 2.5*TransientSoundVolume );
			
		LastFireTime = Level.TimeSeconds;
	}
}

defaultproperties
{
	RanOverDamageType=class'DamTypeNitroGenericXDRoadkill'
	CrushedDamageType=class'DamTypeNitroGenericXDPancake'
	
	VehicleNameString="Nitro TC-1300"
	bAllowAirControl=True
	
	MaxJumpForce=375000.00
	bAllowChargingJump=False
	JumpSound=Sound'boing_spring'
	DaredevilThreshInAirTime=5.0
	DaredevilThreshInAirDistance=65.0
}