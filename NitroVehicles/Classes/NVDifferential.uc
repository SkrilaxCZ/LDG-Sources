class NVDifferential extends Object;

struct JoinedWheels
{
	var SVehicleWheel A;
	var SVehicleWheel B;
};

static function ApplyDifferential(JoinedWheels w)
{
	local float Slip, Lat;
	
	if (w.A.bWheelOnGround && w.B.bWheelOnGround)
	{				
		//HAX!
		Lat = FMin(Abs(w.A.LatSlip), Abs(w.B.LatSlip));		
		w.A.LatSlip = Lat;
		w.B.LatSlip = Lat;	
		
		//for the effect, use absolute values (it ignores nonabsolute)
		//!!INVALIDATES THE VARIABLE!
		Slip = FMin(Abs(w.A.SlipVel), Abs(w.B.SlipVel));		
		w.A.SlipVel = Slip;
		w.B.SlipVel = Slip;
	}
	
}