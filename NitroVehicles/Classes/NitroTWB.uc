//=============================================================================
// NitroTWB.
//=============================================================================
class NitroTWB extends NitroPRV;

var localized string SoloBenderWarning, SoloBenderPenalty;

function ChargeNitro(float DeltaTime, float RealVelocity)
{
	local float ChargeMultiplier;
	
	if (Level.NetMode != NM_Standalone && NumPassengers() < 2)
		ChargeMultiplier = 0.5;
	else
		ChargeMultiplier = 1.0;
	
	if (!bZapped && NitroCharge < 100 && RealVelocity >= NitroMinVelToCharge)
		NitroCharge += DeltaTime * NitroChargeRate * ChargeMultiplier;		
}

function ClientChargeNitro(float DeltaTime, float RealVelocity)
{
	local float ChargeMultiplier;
	
	if (Level.NetMode != NM_Standalone && NumPassengers() < 2)
		ChargeMultiplier = 0.5;
	else
		ChargeMultiplier = 1.0;
	
	if (!bZapped && NitroCharge < 100 && RealVelocity >= NitroMinVelToCharge)
		NitroCharge += DeltaTime * NitroChargeRate * ChargeMultiplier;	
}

function TakeDamage(int Damage, Pawn instigatedBy, Vector Hitlocation, Vector Momentum, class<DamageType> DamageType)
{
	if (ClassIsChildOf(DamageType, class'DamTypeChargingBeam') && ( (instigatedBy != None) && Level.Game.bTeamGame && (GetTeamNum() == instigatedBy.GetTeamNum()) ) )
		Momentum = vect(0.0, 0.0, 0.0);
	
	Super.TakeDamage(Damage, instigatedBy, Hitlocation, Momentum, DamageType);
}

function AdjustDriverDamage(out int Damage, Pawn InstigatedBy, Vector HitLocation, out Vector Momentum, class<DamageType> DamageType)
{
	if (DamageType == class'DamTypePRVCombo')
		Damage *= 1 - (0.15 * FMax(NumPassengers() - 1, 0.0));
	
	Super.AdjustDriverDamage(Damage, InstigatedBy, HitLocation, Momentum, DamageType);
}

simulated function DrawHUD(Canvas C)
{
	local PlayerController PC;
	local float XL, YL;
	local float IconSize, BarXLen, BarYLen, BarBorder;
	local Font KeyFont;
	local float KeyFontHeight;
	local int KeyFontType;
	
	Super.DrawHUD(C);
	
	// Don't draw if we are dead, scoreboard is visible, etc
	PC = PlayerController(Controller);
	if ( Health < 1 || PC == None || PC.myHUD == None || PC.MyHUD.bShowScoreboard || PC.myHUD.bShowLocalStats)
		return;
	
	if (Level.NetMode == NM_Standalone || NumPassengers() >= 2)
		return;
	
	//draw solo bender warning
	BarXLen = C.ClipX*0.15;
	BarYLen = BarXLen / 5;
	BarBorder = 3.0;
	
	IconSize = BarYLen - 2*BarBorder;
	
	//font
	GetSuitableFontForHeight(C, IconSize*0.5, KeyFont, KeyFontHeight, KeyFontType);
	
	C.Font = KeyFont;
	
	//background
	C.DrawColor = C.MakeColor(0,0,0,180);	
	C.SetPos(C.ClipX - (BarXLen + 2*BarBorder + IconSize), C.ClipY - BarYLen);
	C.DrawTile(Texture'HudContent.Generic.HUD', BarXLen + 2*BarBorder + IconSize, BarYLen, 251, 211, 0, 0);
	
	C.DrawColor = C.MakeColor(255,0,0,255);
	C.SetPos(C.ClipX - (BarXLen + IconSize + BarBorder), C.ClipY - (BarYLen - BarBorder));
	C.DrawTile(NitroIcon, IconSize, IconSize,0,0,64,64);
	C.StrLen(SoloBenderWarning, XL, YL);
	C.SetPos(C.ClipX - (BarXLen-BarBorder), C.ClipY - (BarYLen - BarBorder) + IconSize*1/4 - YL/2);
	C.DrawText(SoloBenderWarning);	
	C.SetPos(C.ClipX - (BarXLen-BarBorder), C.ClipY - (BarYLen - BarBorder) + IconSize*3/4 - YL/2);
	C.DrawText(SoloBenderPenalty);	
}


defaultproperties
{
	MaxJumpForce=275000.00
	MaxJumpSpin=1.00
	JumpChargeTime=2.00
	MinimunShieldPassengers=2
	bAllowChargingJump=True
	PassengerWeapons(0)=(WeaponPawnClass=Class'NitroTWBSideGunPawn')
	PassengerWeapons(1)=(WeaponPawnClass=Class'NitroTWBRearGunPawn')
	VehiclePositionString="in a Teamwork NitroBender"
	VehicleNameString="Teamwork NitroBender"
	PlateFallbackName="NITROTWB"
	
	RanOverDamageType=class'DamTypeNitroTWBRoadkill'
	CrushedDamageType=class'DamTypeNitroTWBPancake'
	
	SoloBenderWarning="You are driving solo."
	SoloBenderPenalty="-50% Nitro charging."
}
