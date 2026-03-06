//=============================================================================
// NitroRVMegafunEMPGun.
//=============================================================================

class NitroRVMegafunEMPGun extends NitroRVEMPGunBase;

function TraceFire(Vector Start, Rotator Dir)
{
	local EMP_NormVehicle E;
  local Vector X, End, HitLocation, HitNormal;
  local Actor Other;
  local int Damage, i;
  local Array<ONSVehicle> CollisionHack;
	local ONSVehicle V;

  X = Vector(Dir);
  End = Start + TraceRange * X;

	//HACK: Make sure there isn't any vehicle that does not prevent setting blocking extend traces
	foreach DynamicActors(class'ONSVehicle', V)
	{
		if (!V.bBlockZeroExtentTraces)
		{
			CollisionHack[CollisionHack.Length] = V; 
			V.bBlockZeroExtentTraces = true;
		}
	}

  //skip past vehicle driver
  if (ONSVehicle(Instigator) != None && ONSVehicle(Instigator).Driver != None)
  {
  	ONSVehicle(Instigator).Driver.bBlockZeroExtentTraces = False;
   	Other = Trace(HitLocation, HitNormal, End, Start, True);
   	ONSVehicle(Instigator).Driver.bBlockZeroExtentTraces = true;
  }
  else
		Other = Trace(HitLocation, HitNormal, End, Start, True);

  if (Other != None)
  {
		if (!Other.bWorldGeometry)
    {
      Damage = (DamageMin + Rand(DamageMax - DamageMin));
      
      if (Owner != None && Owner.IsA('NitroVehicle') && (Other.IsA('ONSVehicle') && !Other.IsA('NitroVehicle')) && ( !Level.Game.bTeamGame || (NitroVehicle(Owner).GetTeamNum() != ONSVehicle(Other).GetTeamNum()) ))
  		{
  			if (!NitroVehicle(Owner).IsONSVehicleEMPed(ONSVehicle(Other)))
  			{
	  			E = Spawn(class'EMP_NormVehicle');
	  			E.Register(NitroVehicle(Owner).NVClient);
	  			E.DisableTarget(ONSVehicle(Other));
	  		}
  		}
  		else
     		Other.TakeDamage(Damage, Instigator, HitLocation, Momentum*X, DamageType);
     		
      HitNormal = vect(0,0,0);
    }
	}
	else
  {
    HitLocation = End;
    HitNormal = Vect(0,0,0);
  }

  HitCount++;
  LastHitLocation = HitLocation;
  
  for (i = 0; i < CollisionHack.Length; i++)
  	CollisionHack[i].bBlockZeroExtentTraces = false;
  
  SpawnHitEffects(Other, HitLocation, HitNormal);
}
