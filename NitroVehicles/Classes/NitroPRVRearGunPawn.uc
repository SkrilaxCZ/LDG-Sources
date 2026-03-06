//=============================================================================
// NitroPRVRearGunPawn.
//=============================================================================
class NitroPRVRearGunPawn extends ONSPRVRearGunPawn;

function Fire(optional float F)
{
	if (NitroVehicle(VehicleBase) != None && (NitroVehicle(VehicleBase).bZapped || NitroVehicle(VehicleBase).bRcvrShielded))
		return;
	
	Super.Fire(F);
}

function AltFire(optional float F)
{
	if (NitroVehicle(VehicleBase) != None && (NitroVehicle(VehicleBase).bZapped || NitroVehicle(VehicleBase).bRcvrShielded))
		return;
	
	Super.AltFire(F);
}

function AdjustDriverDamage(out int Damage, Pawn InstigatedBy, Vector HitLocation, out Vector Momentum, class<DamageType> DamageType)
{	
	if (VehicleBase != None && VehicleBase.IsA('NitroVehicle') &&  NitroVehicle(VehicleBase).bShielded)
	{
		Damage = 0;
		Momentum = vect(0,0,0);
	}
	
	Super.AdjustDriverDamage(Damage, InstigatedBy, HitLocation, Momentum, DamageType);
}

function bool PlaceExitingDriver ()
{
  local int i,j;
  local Vector tryPlace,Extent,HitLocation,HitNormal,ZOffset,RandomSphereLoc;
  local float BestDir,NewDir;
  local bool bTrace0,bTrace1;
  local array<Vector> PreferredPositions;
  local array<Vector> SecondaryPositions;

  if ( Driver == None )
    return false;
  
  Extent = Driver.Default.CollisionRadius * vect(1.00,1.00,0.00);
  Extent.Z = Driver.Default.CollisionHeight;
  ZOffset = Driver.Default.CollisionHeight * vect(0.00,0.00,1.00);
  
  if ( VSize(Velocity) > 100 )
  {
    tryPlace = Normal(Velocity Cross vect(0.00,0.00,1.00)) * (CollisionRadius + Driver.Default.CollisionRadius) * 1.25;
    if ( (Controller != None) && (Controller.DirectionHint != vect(0.00,0.00,0.00)) )
    {
      if ( tryPlace Dot Controller.DirectionHint < 0 )
        tryPlace *= -1;
    }
    
    bTrace0 = Trace(HitLocation,HitNormal,Location + tryPlace + ZOffset,Location + ZOffset,False,Extent) == None;
    bTrace1 = Trace(HitLocation,HitNormal,Location - tryPlace + ZOffset,Location + ZOffset,False,Extent) == None;
   
    if ( bTrace0 && bTrace1 )
    {
      bTrace0 = Trace(HitLocation,HitNormal,Location + tryPlace + ZOffset - vect(0.00,0.00,750.00),Location + tryPlace + ZOffset,False,Extent) == None;
      bTrace1 = Trace(HitLocation,HitNormal,Location - tryPlace + ZOffset - vect(0.00,0.00,750.00),Location - tryPlace + ZOffset,False,Extent) == None;
      
      if ( bTrace0 == bTrace1 )
      {
        if ( Driver.SetLocation(Location + tryPlace + ZOffset) )
          return true;
        else if ( Driver.SetLocation(Location - tryPlace + ZOffset) )
          return true;
      } 
      else 
      {
        if ( bTrace0 )
        {
          if ( Driver.SetLocation(Location - tryPlace + ZOffset) )
            return true;
          else if ( Driver.SetLocation(Location + tryPlace + ZOffset) )
            return true;
        }
      }
    } 
    else 
    {
      if ( bTrace0 )
      {
        if ( Driver.SetLocation(Location + tryPlace + ZOffset) )
          return true;
      } 
      else if ( bTrace1 )
      {
        if ( Driver.SetLocation(Location - tryPlace + ZOffset) )
          return true;
      }     
    }
  }
  
  if ( (Controller != None) && (Controller.DirectionHint != vect(0.00,0.00,0.00)) )
  {
    tryPlace = Location;
    BestDir = 0.0;

    for (i = 0; i < ExitPositions.Length; i++)
    {
      NewDir = Normal(ExitPositions[i] - Location) Dot Controller.DirectionHint;
      if ( NewDir > BestDir )
      {
        BestDir = NewDir;
        tryPlace = ExitPositions[i];
      }
    }
    
    Controller.DirectionHint = vect(0.00,0.00,0.00);
    if ( tryPlace != Location )
    {
      if ( bRelativeExitPos )
      {
        if ( ExitPositions[0].Z != 0 )
          ZOffset = vect(0.00,0.00,1.00) * ExitPositions[0].Z;
        else 
          ZOffset = Driver.Default.CollisionHeight * vect(0.00,0.00,2.00);
        
        tryPlace = Location + (tryPlace - ZOffset >> Rotation) + ZOffset;
       
        if ( (Trace(HitLocation,HitNormal,tryPlace,Location + ZOffset,False,Extent) == None) && Driver.SetLocation(tryPlace) )
          return true;
        
      } 
      else if ( Driver.SetLocation(tryPlace) )
      	return true;
      
    }
  }
  
  if ( !bRelativeExitPos )
  {
    for (i = 0; i < ExitPositions.Length; i++)
    {
      if ( (Trace(HitLocation,HitNormal,ExitPositions[i] - vect(0.00,0.00,750.00),ExitPositions[i],False,Extent) == None) )
      {
        SecondaryPositions.Length = SecondaryPositions.Length + 1;
        SecondaryPositions[SecondaryPositions.Length - 1] = ExitPositions[i];
      } 
      else 
      {
        PreferredPositions.Length = PreferredPositions.Length + 1;
        PreferredPositions[PreferredPositions.Length - 1] = ExitPositions[i];
      }
    }
    

    for (i = 0; i < PreferredPositions.Length; i++)
    {
      tryPlace = PreferredPositions[i];
      if ( Driver.SetLocation(tryPlace) )
        return true;
     
      for (j = 0; j < 10; j++ )
      {
        RandomSphereLoc = VRand() * 200 * FMax(FRand(),0.5);
        RandomSphereLoc.Z = Extent.Z * FRand();
        if ( Trace(HitLocation,HitNormal,tryPlace + RandomSphereLoc,tryPlace,False,Extent) == None )
        {
          if ( Driver.SetLocation(tryPlace + RandomSphereLoc) )
            return true;
          
        } 
        else 
        {
          if ( Driver.SetLocation(HitLocation) )
            return true;
        }
      }
      
    }
    
    for (i = 0; i < SecondaryPositions.Length; i++)
    {
      tryPlace = SecondaryPositions[i];
      if ( Driver.SetLocation(tryPlace) )
        return True;

      for (j = 0; j < 10; j++ )
      {
        RandomSphereLoc = VRand() * 200 * FMax(FRand(),0.5);
        RandomSphereLoc.Z = Extent.Z * FRand();
        if ( Trace(HitLocation,HitNormal,tryPlace + RandomSphereLoc,tryPlace,False,Extent) == None )
        {
          if ( Driver.SetLocation(tryPlace + RandomSphereLoc) )
            return true;
          
        } 
        else 
        {
          if ( Driver.SetLocation(HitLocation) )
            return true;
        }
      }

    }
  }
  
  for (i = 0; i < ExitPositions.Length; i++)
  {
    if ( ExitPositions[0].Z != 0 )
      ZOffset = vect(0.00,0.00,1.00) * ExitPositions[0].Z;
    else
      ZOffset = Driver.Default.CollisionHeight * vect(0.00,0.00,2.00);
    
    tryPlace = Location + (ExitPositions[i] - ZOffset >> Rotation) + ZOffset;
    
    if ( Trace(HitLocation,HitNormal,tryPlace,Location + ZOffset,False,Extent) != None )
      continue;
    

    if ( Trace(HitLocation,HitNormal,tryPlace - vect(0.00,0.00,750.00),tryPlace,False,Extent) == None )
    {
      SecondaryPositions.Length = SecondaryPositions.Length + 1;
      SecondaryPositions[SecondaryPositions.Length - 1] = tryPlace;
    } 
    else 
    {
      PreferredPositions.Length = PreferredPositions.Length + 1;
      PreferredPositions[PreferredPositions.Length - 1] = tryPlace;
    }
  }
  
  for (i = 0; i < PreferredPositions.Length; i++)
  {
    if ( Driver.SetLocation(PreferredPositions[i]) )
      return true;
  }
  
  for (i = 0; i < SecondaryPositions.Length; i++)
  {
    if ( Driver.SetLocation(SecondaryPositions[i]) )
    	return true;
  }
  
  return false;
}

defaultproperties
{
	GunClass=Class'NitroPRVRearGun'
	TPCamDistance=450
	VehiclePositionString="in a NitroBender's rear turret"
	VehicleNameString="NitroBender Rear Turret"
}
