class NitroSkid extends Effects;

var vector LastMarkLoc;
var Material MyMat;

simulated function Timer()
{
	AmbientSound=None;
	Super.Timer();
}

simulated function Update(SVehicle veh, int WheelNum, Material surface, float DustSlipThresh, bool bCheckSkidding)
{
	local rotator SkidRot;
		
	if (bCheckSkidding && veh.Wheels[WheelNum].bWheelOnGround && (veh.Wheels[WheelNum].SlipVel > (DustSlipThresh * 0.6) ))
	{	
		if (surface != None)
			MyMat = surface;
			
		if (Owner != None)
		{
			SkidRot = Rotator(Owner.Velocity);
			SkidRot.Roll = 0;
			SkidRot.Pitch = -16376;
		}
		
		if ((VSize(LastMarkLoc - Location) > 30) &&  !Level.bDropDetail)
		{
			Spawn(class'NitroSkidMark', self,, Location, SkidRot);
			LastMarkLoc = Location;
		}
		
		if (PhysicsVolume.bWaterVolume)
			AmbientSound=Sound'GeneralAmbience.waterfx5';
		else if (MyMat != None)
		{
			switch(MyMat.SurfaceType)
			{
				case EST_Default:
				case EST_Rock:
				case EST_Metal:
				case EST_Glass:
				case EST_Flesh:
				case EST_Wood:
					AmbientSound=Sound'Skid_Rock';
					break;
				
				case EST_Dirt:
					AmbientSound=Sound'Skid_Dirt';
					break;
					
				case EST_Plant:
					AmbientSound=Sound'Skid_Grass';
					break;
				
				case EST_Snow:
					AmbientSound=Sound'Skid_Sand';
					break;
				
				case EST_Ice:
				case EST_Water:
					AmbientSound=Sound'GeneralAmbience.waterfx5';
					break;
			}
		}
		
		SetTimer(2.0, false);
	}
	else
		AmbientSound=None;
}

defaultproperties
{
	bHidden=True
	bHardAttach=True
	bNoDelete=False
	SoundRadius=240.000000
	SoundVolume=180
}
