class NitroVehiclesMut extends Mutator
	config(NitroVehicles);

var string MapName;

struct ReplaceStructConfig
{
	var string OldClassName;
	var string NewClassName;
};

struct ReplaceStructClass
{
	var class<Vehicle> OldClass;
	var class<Vehicle> NewClass;
};

var array<class<NitroVehicle> > CustomVehicleProfiles;
var config array<string> CustomVehicleProfileConfig;

var config array<ReplaceStructConfig> VehicleReplacementConfig;
var config array<ReplaceStructConfig> MyLevelVehicleReplacementConfig;

var array<ReplaceStructClass> VehicleReplacementClasses;

//admin settings
var NitroVehiclesClient NVClient;
// whether NV mutator is disabled (needs to be subclassed and implemented)
var bool bNoReplacement;

function PreBeginPlay()
{
	local int i;
	local class<NitroVehicle> profClass;
	
	for(i = 0; i < CustomVehicleProfileConfig.Length; i++)
	{
		profClass = class<NitroVehicle>(DynamicLoadObject(CustomVehicleProfileConfig[i], class'Class'));
		CustomVehicleProfiles.Length = CustomVehicleProfiles.Length + 1;
		CustomVehicleProfiles[CustomVehicleProfiles.Length - 1] = profClass;
	}
	
	NVClient = Spawn(class'NitroVehiclesClient');
	NVClient.bNoReplacement = bNoReplacement;
		
	InitReplacement();
	InitClientRepl();
	BeginReplacement();
}

function InitReplacement()
{
	local int i;
	local class<Vehicle> oldClass, newClass;
		
	//initialize the classes replacement
	for(i = 0; i < VehicleReplacementConfig.Length; i++)
	{
		oldClass = class<Vehicle>(DynamicLoadObject(VehicleReplacementConfig[i].OldClassName, class'Class'));
		newClass = class<Vehicle>(DynamicLoadObject(VehicleReplacementConfig[i].NewClassName, class'Class'));
		
		if (oldClass != None && newClass != None)
		{
			VehicleReplacementClasses.Length = VehicleReplacementClasses.Length + 1;
			VehicleReplacementClasses[VehicleReplacementClasses.Length-1].OldClass = oldClass;
			VehicleReplacementClasses[VehicleReplacementClasses.Length-1].NewClass = newClass;
			Log("Initialized replacement for "$VehicleReplacementConfig[i].OldClassName$" -> "$VehicleReplacementConfig[i].NewClassName$".", 'NitroVehicles');
		}
		else
		{
			//log failure
			Log("Could not initialize replacement for "$VehicleReplacementConfig[i].OldClassName$" -> "$VehicleReplacementConfig[i].NewClassName$".", 'NitroVehicles');
		}
	}
	
	//._.
	for(i = 0; i < MyLevelVehicleReplacementConfig.Length; i++)
	{
		oldClass = class<Vehicle>(DynamicLoadObject(MapName$"."$MyLevelVehicleReplacementConfig[i].OldClassName, class'Class', true));
		newClass = class<Vehicle>(DynamicLoadObject(MyLevelVehicleReplacementConfig[i].NewClassName, class'Class', true));
		
		if (oldClass != None && newClass != None)
		{
			VehicleReplacementClasses.Length = VehicleReplacementClasses.Length + 1;
			VehicleReplacementClasses[VehicleReplacementClasses.Length-1].OldClass = oldClass;
			VehicleReplacementClasses[VehicleReplacementClasses.Length-1].NewClass = newClass;
			Log("Initialized replacement for "$MyLevelVehicleReplacementConfig[i].OldClassName$" -> "$MyLevelVehicleReplacementConfig[i].NewClassName$".", 'NitroVehicles');
		}
		else
		{
			//log failure
			Log("Could not initialize replacement for "$MyLevelVehicleReplacementConfig[i].OldClassName$" -> "$MyLevelVehicleReplacementConfig[i].NewClassName$".", 'NitroVehicles');
		}
	}
}

function InitClientRepl()
{
	local int i, j;
		
	for(i = 0; i < VehicleReplacementClasses.Length; i++)
	{
		NVClient.ReplOldClass[i] = VehicleReplacementClasses[i].OldClass;
		NVClient.ReplNewClass[i] = VehicleReplacementClasses[i].NewClass;
	}
	
	NVClient.ReplOldClass[i] = class'Vehicle'; //dummy flag for replication
	NVClient.ReplNewClass[i] = class'Vehicle'; //dummy flag for replication
	
	j = 0;
	
	for (i = 0; i < 10 && j < CustomVehicleProfiles.Length; i++)
	{
		if (NVClient.VehProfiles[i] != None)
			continue;
			
		NVClient.VehProfiles[i] = CustomVehicleProfiles[j];
		j++;
	}
}

function BeginReplacement()
{
	local int i;
	local ProximityObjective PObj;
	local DestroyableObjective DObj;
	local Trigger Trg;
	
	// If we're not replacing, stop right away
	if (bNoReplacement)
		return;
	
	//replace everyrhing that uses vehicles
	foreach AllActors(class'ProximityObjective', PObj)
	{
		for(i = 0; i < VehicleReplacementClasses.Length; i++)
			if (PObj.ConstraintPawnClass == VehicleReplacementClasses[i].OldClass)
				PObj.ConstraintPawnClass = VehicleReplacementClasses[i].NewClass;
	}
	
	foreach AllActors(class'DestroyableObjective', DObj)
	{
		for(i = 0; i < VehicleReplacementClasses.Length; i++)
			if (DObj.ConstraintPawnClass == VehicleReplacementClasses[i].OldClass)
				DObj.ConstraintPawnClass = VehicleReplacementClasses[i].NewClass;
	}
	
	foreach AllActors(class'Trigger', Trg)
	{
		for(i = 0; i < VehicleReplacementClasses.Length; i++)
			if (Trg.ClassProximityType == VehicleReplacementClasses[i].OldClass)
				Trg.ClassProximityType = VehicleReplacementClasses[i].NewClass;
	}
	
	NVClient.ReplaceVolumes();
}
   
function bool CheckReplacement (Actor Other, out byte bSuperRelevant)
{
	local int i;
	
	if (bNoReplacement)
	{
		// If we are disabled, do not spawn NV
		if (Other.IsA('NitroVehicle'))
			return false;
			
		return true;
	}

	if (Other.IsA('SVehicleFactory'))
	{
		for (i = 0; i < VehicleReplacementClasses.Length; i++)
		{
			if (SVehicleFactory(Other).VehicleClass == VehicleReplacementClasses[i].OldClass)
			{
				SVehicleFactory(Other).VehicleClass = VehicleReplacementClasses[i].NewClass;
				break;
			}
		}
	}
	
	if (Other.IsA('ASVehicleFactory'))
	{	
		//no dmg scaling on NV
		if (Other.IsA('ASVehicleFactory'))
		{
			ASVehicleFactory(Other).VehicleDamageMomentumScale = 1.0;
			ASVehicleFactory(Other).VehicleDriverDamageMult = 1.0;
		}
	}
		
	
	if (Other.IsA('NitroVehicle'))
		NitroVehicle(Other).NVClient = NVClient;

	return true;
}


defaultproperties
{
  RemoteRole=ROLE_None
  FriendlyName="Nitro Vehicles Upgrade"
  Description="The mutator enhances vehicles with a powerful nitro boost. It also adds shield and repair functionality to selected vehicles and brings some new vehicles. The mutator is written specially for Racing."
  VehicleReplacementConfig[0]=(OldClassName="Onslaught.ONSPRV",NewClassName="NitroVehicles.NitroPRV")
  VehicleReplacementConfig[1]=(OldClassName="Onslaught.ONSRV",NewClassName="NitroVehicles.NitroRV")
  VehicleReplacementConfig[2]=(OldClassName="OnslaughtBP.ONSArtillery",NewClassName="NitroVehicles.NitroSPMA")
  VehicleReplacementConfig[3]=(OldClassName="OnslaughtFull.ONSGenericSD",NewClassName="NitroVehicles.NitroGenericSD")
  VehicleReplacementConfig[4]=(OldClassName="Onslaught.ONSAttackCraft",NewClassName="NitroVehicles.NitroRaptor")
  # Replace abstract classes in case they are used in blocking volumes
  VehicleReplacementConfig[5]=(OldClassName="Onslaught.ONSWheeledCraft",NewClassName="NitroVehicles.NitroWheeledVehicle")
  VehicleReplacementConfig[6]=(OldClassName="Onslaught.ONSChopperCraft",NewClassName="NitroVehicles.NitroChopperVehicle")
  // Enabled by default
  bNoReplacement=False
}
