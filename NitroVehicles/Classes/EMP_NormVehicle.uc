class EMP_NormVehicle extends Actor;

var ONSVehicle Target;
var Material EMPOverlay;
var NitroVehiclesClient NVClient;
var EMP_NormVehicle Next;

function Register(NitroVehiclesClient Cl)
{	
	local EMP_NormVehicle E;
	
	if (Cl == None)
		Destroy();
		
	NVClient = Cl;	
		
	if (NVClient.BaseONSEMP == None)
		NVClient.BaseONSEMP = self;
	else
	{
		E = NVClient.BaseONSEMP;
		
		while (E.Next != None)
			E = E.Next;
			
		E.Next = self;
	}
}

function DisableTarget(ONSVehicle V)
{
	local int i;
	
	if (V == None)
		Destroy();
	
	Target = V;
	
	SetTimer(class'NitroVehicle'.default.ZapDuration, false);
	V.SetOverlayMaterial(EMPOverlay, class'NitroVehicle'.default.ZapDuration, false);
	
	for(i = 0; i < V.Weapons.Length; i++)
	{
		if (V.Weapons[i] != None)
			V.Weapons[i].SetOverlayMaterial(EMPOverlay, class'NitroVehicle'.default.ZapDuration, false);
	}
	
	for(i = 0; i < V.WeaponPawns.Length; i++)
	{
		if (V.WeaponPawns[i] != None && V.WeaponPawns[i].Gun != None)
			V.WeaponPawns[i].Gun.SetOverlayMaterial(EMPOverlay, class'NitroVehicle'.default.ZapDuration, false);
	}
}

function Tick(float DeltaTime)
{
	if (Target != None)
	{
		if(Target.IsA('ONSChopperCraft'))
		{
			ONSChopperCraft(Target).OutputThrust = 0.0;
			ONSChopperCraft(Target).OutputStrafe = 0.0;
			ONSChopperCraft(Target).OutputRise   = 0.0;
		}
		else if(Target.IsA('ONSHoverCraft'))
		{
			ONSHovercraft(Target).OutputThrust = 0.0;
			ONSHovercraft(Target).OutputStrafe = 0.0;
		}
		else if(Target.IsA('ONSHoverTank'))
		{
			ONSHoverTank(Target).OutputThrust = 0.0;
			ONSHoverTank(Target).OutputTurn   = 0.0;
		}
		else if(Target.IsA('ONSWheeledCraft'))
		{
			ONSWheeledCraft(Target).OutputGas  = 0.0;
			ONSWheeledCraft(Target).OutputBrake = 0.0;
		}
	}
}

function Timer()
{
	Destroy();
}

function Destroyed()
{
	local EMP_NormVehicle E;
	
	if (NVClient == None)
		return;
		
	if (NVClient.BaseONSEMP == self)
		NVClient.BaseONSEMP = Next;
	else
	{
		E = NVClient.BaseONSEMP;
		
		while (E.Next != self)
			E = E.Next;
			
		E.Next = Next;
	}
	
	NVClient = None;
}

defaultproperties
{
	RemoteRole=ROLE_None
	EMPOverlay=Shader'XGameShaders.LightningHit'
	bHidden=true
}