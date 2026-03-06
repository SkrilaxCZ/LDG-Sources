//=============================================================================
// NitroVehiclesInteraction
//=============================================================================
class NitroVehiclesInteraction extends Interaction;

var bool bShowDebug;

var localized string MenuName;
var localized string MenuHelp;
var localized string ConfigNitroVehiclesText;

var NitroVehiclesClientSettings MySettings;
var class<NitroVehicle> VehProfiles[10];

// Needed so that we don't call ModifyMenu again even when when it already added the new tab.
var private bool bMenuModified;

const SHOW_TAB_STRING = "NV8_CS1";

event Initialized()
{	
	local UT2K4PlayerLoginMenu Menu;
	
	MySettings = new(none, "NVClientSettings") class'NitroVehiclesClientSettings';
			
	if (MySettings.ShowTabOnInitString != SHOW_TAB_STRING)
	{
		if (!GUIController(ViewportOwner.Actor.Player.GUIController).OpenMenu(UnrealPlayer(ViewportOwner.Actor).LoginMenuClass))
			return;
		
		if(!bMenuModified)
			ModifyMenu();
		
		Menu = UT2K4PlayerLoginMenu(GUIController(ViewportOwner.Actor.Player.GUIController).FindPersistentMenuByName( UnrealPlayer(ViewportOwner.Actor).LoginMenuClass ));
		if( Menu != none )
		{
			Menu.c_Main.ActivateTabByName(MenuName, true);
			
			MySettings.ShowTabOnInitString = SHOW_TAB_STRING;
			MySettings.SaveConfig();
			
			GUIController(ViewportOwner.Actor.Player.GUIController).OpenMenu("GUI2K4.GUI2K4QuestionPage");
			GUIQuestionPage(GUIController(ViewportOwner.Actor.Player.GUIController).TopPage()).SetupQuestion(ConfigNitroVehiclesText, 1, 1);
		}
	}
}

function ModifyMenu()
{
	local UT2K4PlayerLoginMenu Menu;
	local GUITabPanel Panel;
 
	// Try get the menu, will return none if the menu is not open!.
	Menu = UT2K4PlayerLoginMenu(GUIController(ViewportOwner.Actor.Player.GUIController).FindPersistentMenuByName( UnrealPlayer(ViewportOwner.Actor).LoginMenuClass ));
	if( Menu != none )
	{
		// You can use the panel reference to do the modifications to the tab etc.
		Panel = Menu.c_Main.AddTab(MenuName, string( class'NitroVehiclesMenuPanel' ),, MenuHelp);
		bMenuModified = true;
 
		// Uncomment if tick is not needed for anything else than ModifyMenu.
		Disable('Tick');
		bRequiresTick = false;
 	}
}
 
function Tick( float DeltaTime )
{
	if( !bMenuModified )
		ModifyMenu();
}

function ProfileUpdated()
{
	if (ViewPortOwner.Actor.Pawn != None && ViewPortOwner.Actor.Pawn.IsA('NitroVehicle'))
		NitroVehicle(ViewPortOwner.Actor.Pawn).SendUserSettings();
}

function bool KeyEvent(EInputKey Key, EInputAction Action, FLOAT Delta )
{
	if (ViewPortOwner.Actor.Pawn == None)
		return Super.KeyEvent(Key,Action,Delta);
				
	//Send console commands when we're in nitro vehicle
	if (NitroVehicle(ViewPortOwner.Actor.Pawn) != None)
	{
		if ((Action == IST_Press) && MySettings.bMeepMeepKeyEnabled && (Key == MySettings.MeepMeepKey || Key == MySettings.MeepMeepKey2))
		{
			ConsoleCommand("MeepMeep");
			return true;
		}
		
		if(ViewPortOwner.Actor.IsInState('RoundEnded') || ViewPortOwner.Actor.IsInState('GameEnded'))
			return Super.KeyEvent(Key,Action,Delta);
		
		if ((Action == IST_Press) && MySettings.bNitroKeyEnabled && (Key == MySettings.NitroKey || Key == MySettings.NitroKey2))
		{
			ConsoleCommand("NitroOn");
			if (ViewPortOwner.Actor.Pawn.IsA('NitroHybridBender') || ViewPortOwner.Actor.Pawn.IsA('NitroChopperVehicle'))
				return true;
		}
		else if ((Action == IST_Release) && MySettings.bNitroKeyEnabled && (Key == MySettings.NitroKey || Key == MySettings.NitroKey2))
		{
			ConsoleCommand("NitroOff");
			if (ViewPortOwner.Actor.Pawn.IsA('NitroHybridBender') || ViewPortOwner.Actor.Pawn.IsA('NitroChopperVehicle'))
				return true;
		}
		else if ((Action == IST_Press) && MySettings.bRepairKeyEnabled && (Key == MySettings.RepairKey || Key == MySettings.RepairKey2))
		{
			ConsoleCommand("Repair");
			return true;
		}
		else if ((Action == IST_Press) && MySettings.bShieldKeyEnabled && (Key == MySettings.ShieldKey || Key == MySettings.ShieldKey2))
		{
			ConsoleCommand("Shield");
			return true;
		} 
	}
	else if (NitroPRVx(ViewPortOwner.Actor.Pawn) != None)
	{
		if ((Action == IST_Press) && MySettings.bNitroKeyEnabled && (Key == MySettings.NitroKey || Key == MySettings.NitroKey2))
		{
			ConsoleCommand("NitroOn");
			return true;
		}
	}
	
		
	return Super.KeyEvent(Key,Action,Delta);
}

exec function NVDebug()
{
	//don't bother if someone wishes to use it on server
	//doesn't show anything "forbidden"
	//instead if something fails, it would be good if this is noted
	bShowDebug = !bShowDebug;
}

simulated function string ColorCode(byte R, byte G, byte B)
{
	return Chr(0x1B) $ Chr(Max(1,R)) $ Chr(Max(1,G)) $ Chr(Max(1,B));
}

function PostRender( canvas Canvas )
{	
	local float XL, YL, BaseY, PosY;
	local NitroVehicle Veh;
	local float BoostForce, SlopeModifier, TurnAngVel, GroundVelSize, GroundTurnAng, TurnDampingScale, GravityTireloadFix;
	local Actor.KRigidBodyState rbState;
	local vector worldUp, worldRight, worldForward, AngVel, KVel, GroundVel;
	local vector GravityAltitude;
	local float GravityElevation;
	local rotator GravityRot, AltY, AltX;
	local string forX,forY,forZ;
	local string trqX,trqY,trqZ;
	
	local int i, TireOverload;
	local float TireLoad;
	
	local string ccWhite, ccYellow, ccRed;
	
	if (!bShowDebug || ViewPortOwner.Actor.ViewTarget == None)
		return;
		
	if (NitroVehicle(ViewPortOwner.Actor.ViewTarget) != None)
		Veh = NitroVehicle(ViewPortOwner.Actor.ViewTarget);
	else if (ViewPortOwner.Actor.ViewTarget.IsA('ONSWeaponPawn') && ONSWeaponPawn(ViewPortOwner.Actor.ViewTarget).VehicleBase != None && ONSWeaponPawn(ViewPortOwner.Actor.ViewTarget).VehicleBase.IsA('NitroVehicle'))
		Veh = NitroVehicle(ONSWeaponPawn(ViewPortOwner.Actor.ViewTarget).VehicleBase);
	
	if (Veh != None)
	{
		Canvas.Font = ViewPortOwner.Actor.MyHud.GetConsoleFont(Canvas);
		GravityRot = Veh.Rotation - rotator(Veh.PhysicsVolume.Gravity);
		GravityRot.Pitch -= 16384;
		
		AltX.Pitch = GravityRot.Pitch;
		AltY.Pitch = GravityRot.Roll;
		AltY.Yaw = 16384;	
		
		Veh.KGetRigidBodyState(rbState);
		KVel = Veh.KRBVecToVector(rbState.LinVel);
		AngVel = Veh.KRBVecToVector(rbState.AngVel);
		
		worldForward = QuatRotateVector(rbState.Quaternion, vect(1,0,0));
		worldRight = QuatRotateVector(rbState.Quaternion, vect(0,1,0));
		worldUp = QuatRotateVector(rbState.Quaternion, vect(0,0,1));
	
		TurnAngVel = AngVel Dot worldUp;
		
		GravityAltitude = vector(AltX) + vector(AltY);
		GravityElevation = Atan(GravityAltitude.Z, Sqrt(GravityAltitude.X * GravityAltitude.X + GravityAltitude.Y * GravityAltitude.Y));
		GravityTireloadFix = 1.0 / Cos(FClamp(0.0, Abs(GravityElevation), pi/3 /* 60 degrees */));
		
		GroundVel =KVel - (worldUp * (KVel Dot worldUp));
		GroundVelSize = VSize(GroundVel);		
		GroundTurnAng = Acos(Abs((GroundVel Dot worldForward) / GroundVelSize)) / pi * 180.0;

		TireLoad = 0;
		TireOverload = 0;
		
		if (Veh.Wheels.Length > 0)
		{
			for (i = 0; i < Veh.Wheels.Length; i++)
			{
				TireLoad += Veh.Wheels[i].TireLoad;
				if (Veh.Wheels[i].TireLoad > Veh.WheelTireOverloadThreshold)
					TireOverload++;
			}
			
			TireLoad /= Veh.Wheels.Length;
		}

		if (Veh.bVehicleOnGround)
		{
			if (Veh.OutputSteering * TurnAngVel * Veh.ForwardVel >= 0.0)
				TurnDampingScale = InterpCurveEval(Veh.TurnDampingRestitution, GroundTurnAng * Abs(Veh.OutputSteering));
			else
				TurnDampingScale = 1.0 - Abs(Veh.OutputSteering);
		}
		else
			TurnDampingScale = 1.0;

		BaseY = 0.25 * Canvas.ClipY;
		Canvas.SetDrawColor(0, 255, 0);
		Canvas.SetPos(5, BaseY+ PosY);
		Canvas.TextSize("Nitro Vehicles v8p14 Debug Info", XL, YL);	
		Canvas.DrawText("Nitro Vehicles v8p14 Debug Info");
		PosY += YL + 5;

		//plot some properties		
		Canvas.SetDrawColor(255, 255, 255);
		
		ccWhite = ColorCode(255,255,255);
		ccYellow = ColorCode(255,255,0);
		ccRed = ColorCode(255,0,0);
		
		Canvas.SetPos(5, BaseY + PosY);		
		Canvas.DrawText(ccWhite $ "Engine RPM: " $ ccYellow $ Veh.EngineRPM);
		PosY += YL + 5;
		
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "Vehicle MPH: " $ ccYellow $ Veh.VehicleMPH);
		PosY += YL + 5;
					
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "Avg. Tire Load (N): " $ ccYellow $ TireLoad);
		PosY += YL + 5;
				
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "Avg. Tire Load (G): " $ ccYellow $ TireLoad * GravityTireloadFix);
		PosY += YL + 5;
		
		Canvas.SetPos(5, BaseY + PosY);
		if (TireOverload == 0)
			Canvas.DrawText(ccWhite $ "Tires Overloaded: " $ ccYellow $ "0");
		else
			Canvas.DrawText(ccWhite $ "Tires Overloaded: " $ ccRed $ TireOverload);
		PosY += YL + 5;
		
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "Turn Velocity: " $ ccYellow $ TurnAngVel);
		PosY += YL + 5;
				
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "Turn Damping Scale: " $ ccYellow $ TurnDampingScale);
		PosY += YL + 5;
		
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "Velocity: " $ ccYellow $ VSize(KVel));
		PosY += YL + 5;
		
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "Groud Velocity: " $ ccYellow $ VSize(GroundVel));
		PosY += YL + 5;
		
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "Wheel PenScale: " $ ccYellow $ InterpCurveEval(Veh.WheelPenScaleCurve, VSize(GroundVel)) * Veh.UserBouncingMod);
		PosY += YL + 5;
								
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "Grav. Pitch: " $ ccYellow $ GravityRot.Pitch);
		PosY += YL + 5;	
		
		if (Veh.Gear == 0)
			BoostForce = InterpCurveEval(Veh.BoostForceMagnitude, 0);
		else
			BoostForce = InterpCurveEval(Veh.BoostForceMagnitude, Veh.VehicleMPH);
		
		if (GravityRot.Pitch > 0)
			SlopeModifier = InterpCurveEval(Veh.SlopeForceModifier, GravityRot.Pitch);
		else
			SlopeModifier = InterpCurveEval(Veh.SlopeForceModifier, 0);
		
		//not below zero
		BoostForce = FMax(BoostForce, 0);
		SlopeModifier = FMax(SlopeModifier, 0);
		
		//force
		Canvas.SetPos(5, BaseY + PosY);
		
		forX = string(Veh.NVVehicleForce.X);
		
		if (Veh.NVVehicleForce.X >= 0.0)
			forX = " " $ forX;
					
		forY = string(Veh.NVVehicleForce.Y);
		
		if (Veh.NVVehicleForce.Y >= 0.0)
			forY = " " $ forY;
			
		forZ = string(Veh.NVVehicleForce.Z);
		
		if (Veh.NVVehicleForce.Z >= 0.0)
			forZ = " " $ forZ;
		
		Canvas.DrawText(ccWhite $ "NV Force:  ("$ ccYellow $ forX $ ccWhite $ ", "
																						$ ccYellow $ forY $ ccWhite $ ", "
																						$ ccYellow $ forZ $ ccWhite $ ")");
		PosY += YL + 5;
		
		//torque
		Canvas.SetPos(5, BaseY + PosY);
		
		trqX = string(Veh.NVVehicleTorque.X);
		
		if (Veh.NVVehicleTorque.X >= 0.0)
			trqX = " " $ trqX;
					
		trqY = string(Veh.NVVehicleTorque.Y);
		
		if (Veh.NVVehicleTorque.Y >= 0.0)
			trqY = " " $ trqY;
			
		trqZ = string(Veh.NVVehicleTorque.Z);
		
		if (Veh.NVVehicleTorque.Z >= 0.0)
			trqZ = " " $ trqZ;
		
		Canvas.DrawText(ccWhite $ "NV Torque: ("$ ccYellow $ trqX $ ccWhite $ ", "
																						$ ccYellow $ trqY $ ccWhite $ ", "
																						$ ccYellow $ trqZ $ ccWhite $ ")");
		PosY += YL + 5;
		
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "User Steering: " $ ccYellow $ Veh.UserSteeringMod);
		PosY += YL + 5;
		
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "User Braking: " $ ccYellow $ Veh.UserBrakingMod);
		PosY += YL + 5;
		
		Canvas.SetPos(5, BaseY + PosY);
		Canvas.DrawText(ccWhite $ "User Bouncing: " $ ccYellow $ Veh.UserBouncingMod);
		PosY += YL + 5;
		
	}
}

//remove myself if level changed
event NotifyLevelChange()
{
	local UT2K4PlayerLoginMenu LoginMenu;
	
	//remove the tab
	foreach AllObjects(class'UT2K4PlayerLoginMenu', LoginMenu)
		LoginMenu.c_Main.RemoveTab(MenuName);
	
	Master.RemoveInteraction(self);
}

defaultproperties
{
	bVisible=true
	bRequiresTick=true
	
	MenuName="Nitro Vehicles"
	MenuHelp="Nitro Vehicles Configuration"
	ConfigNitroVehiclesText="This server is running Nitro Vehicles.||Please configure here your key assignments for Nitro Vehicles. The key assignments do not have to be unique and only take effect inside a Nitro Vehicle.||You can newly also configure vehicle parameters."
}