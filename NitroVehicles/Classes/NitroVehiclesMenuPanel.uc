class NitroVehiclesMenuPanel extends MidGamePanel
	dependsOn(Interactions);

var NitroVehiclesClientSettings MySettings;
var NitroVehiclesInteraction MyInteraction;

var automated KeyBindEdit e_NitroEdit,e_NitroEdit2;
var automated KeyBindEdit e_RepairEdit,e_RepairEdit2;
var automated KeyBindEdit e_ShieldEdit,e_ShieldEdit2;
var automated KeyBindEdit e_MeepMeepEdit,e_MeepMeepEdit2;

var automated GUILabel l_NitroLabel;
var automated GUILabel l_RepairLabel;
var automated GUILabel l_ShieldLabel;
var automated GUILabel l_MeepMeepLabel;

var automated moCheckBox c_SkiddingCheckBox;
var automated moCheckBox c_DoDaredevilCheckBox;
var automated moCheckBox c_DrawKeysCheckBox;

var automated GUIEditBox b_Caption;
var automated GUIEditBox b_Settings;
var automated GUIEditBox b_Properties;

var automated moComboBox c_ProfileComboBox;

var automated GUISlider sl_Steering;
var automated GUISlider sl_Braking;
var automated GUISlider sl_Bouncing;

var automated GUILabel l_SteeringLabel;
var automated GUILabel l_BrakingLabel;
var automated GUILabel l_BouncingLabel;

var automated GUILabel l_SteeringValueLabel;
var automated GUILabel l_BrakingValueLabel;
var automated GUILabel l_BouncingValueLabel;

var localized string NitroText;
var localized string RepairText;
var localized string ShieldText;
var localized string MeepMeepText;
var localized string CaptionText;
var localized string SettingsText;
var localized string PropertiesText;
var localized string CheckSkiddingText;
var localized string DoDaredevilText;
var localized string DrawKeysText;

var localized string ProfileText;

var localized string SteeringText;
var localized string BrakingText;
var localized string BouncingText;

function InitComponent( GUIController InController, GUIComponent InOwner )
{
	local NitroVehiclesInteraction LocInteraction;
	local int i;
	
	//fetch my settings via AllObjects
	foreach AllObjects(class'NitroVehiclesInteraction', LocInteraction)
	{
		MyInteraction = LocInteraction;
		MySettings = MyInteraction.MySettings;
		break;
	}
	
	b_Caption.Caption = CaptionText;
	b_Settings.Caption = SettingsText;
	b_Properties.Caption = PropertiesText;
	l_NitroLabel.Caption = NitroText;
	l_RepairLabel.Caption = RepairText;
	l_ShieldLabel.Caption = ShieldText;
	l_MeepMeepLabel.Caption = MeepMeepText;
	c_SkiddingCheckBox.Caption = CheckSkiddingText;
	c_DoDaredevilCheckBox.Caption = DoDaredevilText;
	c_DrawKeysCheckBox.Caption = DrawKeysText;
	
	c_ProfileComboBox.Caption = ProfileText;
	l_SteeringLabel.Caption = SteeringText;
	l_BrakingLabel.Caption = BrakingText;
	l_BouncingLabel.Caption = BouncingText;
	
	sl_Steering.Value = 1.0;
	sl_Braking.Value = 1.0;
	sl_Bouncing.Value = 1.0;
	
	l_SteeringValueLabel.Caption = "100%";
	l_BrakingValueLabel.Caption = "100%";
	l_BouncingValueLabel.Caption = "100%";
		
	Super.InitComponent(InController, InOwner);
	
	for (i = 0; i < 50 && MyInteraction.VehProfiles[i] != None; i++)
		c_ProfileComboBox.AddItem(MyInteraction.VehProfiles[i].default.UserProfileMenuName);
		
	c_ProfileComboBox.SetIndex(0);
	
	LoadProfileValues();
	
	c_SkiddingCheckBox.Checked(MySettings.bCheckSkidding);
	c_DoDaredevilCheckBox.Checked(MySettings.bDoDaredevil);
	c_DrawKeysCheckBox.Checked(MySettings.bDrawKeys);
}

function NitroKeyInit(out byte keyCode)
{
	keyCode = MySettings.NitroKey;
}

function NitroKeyInit2(out byte keyCode)
{
	keyCode = MySettings.NitroKey2;
}

function RepairKeyInit(out byte keyCode)
{
	keyCode = MySettings.RepairKey;
}

function RepairKeyInit2(out byte keyCode)
{
	keyCode = MySettings.RepairKey2;
}

function ShieldKeyInit(out byte keyCode)
{
	keyCode = MySettings.ShieldKey;
}

function ShieldKeyInit2(out byte keyCode)
{
	keyCode = MySettings.ShieldKey2;
}

function MeepMeepKeyInit(out byte keyCode)
{
	keyCode = MySettings.MeepMeepKey;
}

function MeepMeepKeyInit2(out byte keyCode)
{
	keyCode = MySettings.MeepMeepKey2;
}

function NitroKeyChanged(byte keyCode)
{
	MySettings.NitroKey = EInputKey(keyCode);
	MySettings.SaveConfig();
}

function NitroKeyChanged2(byte keyCode)
{
	MySettings.NitroKey2 = EInputKey(keyCode);
	MySettings.SaveConfig();
}

function RepairKeyChanged(byte keyCode)
{
	MySettings.RepairKey = EInputKey(keyCode);
	MySettings.SaveConfig();
}

function RepairKeyChanged2(byte keyCode)
{
	MySettings.RepairKey2 = EInputKey(keyCode);
	MySettings.SaveConfig();
}

function ShieldKeyChanged(byte keyCode)
{
	MySettings.ShieldKey = EInputKey(keyCode);
	MySettings.SaveConfig();
}

function ShieldKeyChanged2(byte keyCode)
{
	MySettings.ShieldKey2 = EInputKey(keyCode);
	MySettings.SaveConfig();
}

function MeepMeepKeyChanged(byte keyCode)
{
	MySettings.MeepMeepKey = EInputKey(keyCode);
	MySettings.SaveConfig();
}

function MeepMeepKeyChanged2(byte keyCode)
{
	MySettings.MeepMeepKey2 = EInputKey(keyCode);
	MySettings.SaveConfig();
}

function CheckSkiddingChanged(GUIComponent Sender)
{
	MySettings.bCheckSkidding = c_SkiddingCheckBox.IsChecked();
	MySettings.SaveConfig();
}

function DoDaredevilChanged(GUIComponent Sender)
{
	MySettings.bDoDaredevil = c_DoDaredevilCheckBox.IsChecked();
	MySettings.SaveConfig();
}

function DrawKeysChanged(GUIComponent Sender)
{
	MySettings.bDrawKeys = c_DrawKeysCheckBox.IsChecked();
	MySettings.SaveConfig();
}

function SteeringSliderChanged(GUIComponent C)
{
	l_SteeringValueLabel.Caption = (int(Round(sl_Steering.Value*100))) $ "%";
	SaveProfileValues();
}

function BrakingSliderChanged(GUIComponent C)
{
	l_BrakingValueLabel.Caption = (int(Round(sl_Braking.Value*100))) $ "%";
	SaveProfileValues();
}

function BouncingSliderChanged(GUIComponent C)
{
	l_BouncingValueLabel.Caption = (int(Round(sl_Bouncing.Value*100))) $ "%";
	SaveProfileValues();
}

function ProfileChanged(GUIComponent C)
{
	LoadProfileValues();
}

function LoadProfileValues()
{
	local string ProfCls;
	local int i;
	
	ProfCls = MyInteraction.VehProfiles[c_ProfileComboBox.GetIndex()].default.UserProfileName;
	
	for (i = 0; i < 10; i++)
	{
		if (MySettings.VehicleProfiles[i].ProfileName == "")
		{
			sl_Steering.Value = 1.0;
			sl_Braking.Value = 1.0;
			sl_Bouncing.Value = 1.0;
			break;
		} 
		else if (MySettings.VehicleProfiles[i].ProfileName ~= ProfCls)
		{
			sl_Steering.Value = MySettings.VehicleProfiles[i].Steering;
			sl_Braking.Value = MySettings.VehicleProfiles[i].Braking;
			sl_Bouncing.Value = MySettings.VehicleProfiles[i].Bouncing;
			break;
		}
	}
	
	l_SteeringValueLabel.Caption = (int(Round(sl_Steering.Value*100))) $ "%";
	l_BrakingValueLabel.Caption = (int(Round(sl_Braking.Value*100))) $ "%";
	l_BouncingValueLabel.Caption = (int(Round(sl_Bouncing.Value*100))) $ "%";
}

function SaveProfileValues()
{
	local string ProfCls;
	local int i;
	
	ProfCls = MyInteraction.VehProfiles[c_ProfileComboBox.GetIndex()].default.UserProfileName;
	
	for (i = 0; i < 10; i++)
	{
		if (MySettings.VehicleProfiles[i].ProfileName == "")
			MySettings.VehicleProfiles[i].ProfileName = ProfCls;
		
		if (MySettings.VehicleProfiles[i].ProfileName ~= ProfCls)
		{
			MySettings.VehicleProfiles[i].Steering = float(int(Round(sl_Steering.Value * 100))) / 100.0;
			MySettings.VehicleProfiles[i].Braking = float(int(Round(sl_Braking.Value * 100))) / 100.0;
			MySettings.VehicleProfiles[i].Bouncing = float(int(Round(sl_Bouncing.Value * 100))) / 100.0;
			MySettings.SaveConfig();
			MyInteraction.ProfileUpdated();
			break;
		}
	}
}

function Free()
{
	MyInteraction = None;
	MySettings = None;
	Super.Free();
}

defaultProperties
{	
	CaptionText="Key Assignments"
	SettingsText="Settings"
	PropertiesText="Vehicle Tuning"
	NitroText="Nitro / Transform"
	RepairText="Repair"
	ShieldText="Shield"
	MeepMeepText="Meep Meep"
	CheckSkiddingText="Skidding Effects"
	DoDaredevilText="Show Stunt Info"
	DrawKeysText="Draw Key Hints"
	SteeringText="Steering"
	BrakingText="Braking"
	BouncingText="Suspension"
	ProfileText="Vehicle"
		
	Begin Object Class=GUIEditBox Name=MyBorder
		WinWidth				=	0.980000
		WinHeight				=	0.040000
		WinLeft					=	0.010000
		WinTop					=	0.020000
		bReadOnly				= true
		bTabStop				=	false
		bNeverFocus			= true
	End Object
	b_Caption=MyBorder
		
	
	Begin Object Class=GUILabel Name=NitroLabel
		TextColor				= (R=255,G=255,B=255,A=255)
		WinWidth				=	0.350000
		WinHeight				=	0.040000
		WinLeft					=	0.225000
		WinTop					=	0.085000
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	l_NitroLabel=NitroLabel
	
	Begin Object Class=KeyBindEdit Name=NitroEdit
		WinWidth				=	0.150000
		WinHeight				=	0.040000
		WinLeft					=	0.470000
		WinTop					=	0.085000
		OnInitKey				= NitroKeyInit
		OnKeyChanged		= NitroKeyChanged
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	e_NitroEdit=NitroEdit
	
	Begin Object Class=KeyBindEdit Name=NitroEdit2
		WinWidth				=	0.150000
		WinHeight				=	0.040000
		WinLeft					=	0.670000
		WinTop					=	0.085000
		OnInitKey				= NitroKeyInit2
		OnKeyChanged		= NitroKeyChanged2
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	e_NitroEdit2=NitroEdit2
	
	
	
	Begin Object Class=GUILabel Name=RepairLabel
		TextColor				= (R=255,G=255,B=255,A=255)
		WinWidth				=	0.350000
		WinHeight				=	0.040000
		WinLeft					=	0.225000
		WinTop					=	0.145000
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	l_RepairLabel=RepairLabel
	
	Begin Object Class=KeyBindEdit Name=RepairEdit
		WinWidth				=	0.150000
		WinHeight				=	0.040000
		WinLeft					=	0.470000
		WinTop					=	0.145000
		OnInitKey				= RepairKeyInit
		OnKeyChanged		= RepairKeyChanged
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	e_RepairEdit=RepairEdit
	
	Begin Object Class=KeyBindEdit Name=RepairEdit2
		WinWidth				=	0.150000
		WinHeight				=	0.040000
		WinLeft					=	0.670000
		WinTop					=	0.145000
		OnInitKey				= RepairKeyInit2
		OnKeyChanged		= RepairKeyChanged2
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	e_RepairEdit2=RepairEdit2
	
	
	
	Begin Object Class=GUILabel Name=ShieldLabel
		TextColor				= (R=255,G=255,B=255,A=255)
		WinWidth				=	0.350000
		WinHeight				=	0.040000
		WinLeft					=	0.225000
		WinTop					=	0.205000
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	l_ShieldLabel=ShieldLabel
	
	Begin Object Class=KeyBindEdit Name=ShieldEdit
		WinWidth				=	0.150000
		WinHeight				=	0.040000
		WinLeft					=	0.470000
		WinTop					=	0.205000
		OnInitKey				= ShieldKeyInit
		OnKeyChanged		= ShieldKeyChanged
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	e_ShieldEdit=ShieldEdit
	
	Begin Object Class=KeyBindEdit Name=ShieldEdit2
		WinWidth				=	0.150000
		WinHeight				=	0.040000
		WinLeft					=	0.670000
		WinTop					=	0.205000
		OnInitKey				= ShieldKeyInit2
		OnKeyChanged		= ShieldKeyChanged2
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	e_ShieldEdit2=ShieldEdit2
	
	
	
	Begin Object Class=GUILabel Name=MeepMeepLabel
		TextColor				= (R=255,G=255,B=255,A=255)
		WinWidth				=	0.350000
		WinHeight				=	0.040000
		WinLeft					=	0.225000
		WinTop					=	0.265000
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	l_MeepMeepLabel=MeepMeepLabel
	
	Begin Object Class=KeyBindEdit Name=MeepMeepEdit
		WinWidth				=	0.150000
		WinHeight				=	0.040000
		WinLeft					=	0.470000
		WinTop					=	0.265000
		OnInitKey				= MeepMeepKeyInit
		OnKeyChanged		= MeepMeepKeyChanged
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	e_MeepMeepEdit=MeepMeepEdit
	
	Begin Object Class=KeyBindEdit Name=MeepMeepEdit2
		WinWidth				=	0.150000
		WinHeight				=	0.040000
		WinLeft					=	0.670000
		WinTop					=	0.265000
		OnInitKey				= MeepMeepKeyInit2
		OnKeyChanged		= MeepMeepKeyChanged2
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	e_MeepMeepEdit2=MeepMeepEdit2
	
	
	Begin Object Class=GUIEditBox Name=MyBorder2
		WinWidth				=	0.980000
		WinHeight				=	0.040000
		WinLeft					=	0.010000
		WinTop					=	0.325000
		bReadOnly				= true
		bTabStop				=	false
		bNeverFocus			= true
	End Object
	b_Settings=MyBorder2
	
	Begin Object Class=moCheckBox Name=CheckSkiddingBox
		WinWidth				=	0.595000
		WinHeight				=	0.040000
		WinLeft					=	0.225000
		WinTop					=	0.385000
		CaptionWidth		= 0.200000
		OnChange		    = CheckSkiddingChanged
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	c_SkiddingCheckBox=CheckSkiddingBox
	
	Begin Object Class=moCheckBox Name=DoDaredevilCheckBox
		WinWidth				=	0.595000
		WinHeight				=	0.040000
		WinLeft					=	0.225000
		WinTop					=	0.455000
		CaptionWidth		= 0.200000
		OnChange		    = DoDaredevilChanged
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	c_DoDaredevilCheckBox=DoDaredevilCheckBox
	
	Begin Object Class=moCheckBox Name=DrawKeysBox
		WinWidth				=	0.595000
		WinHeight				=	0.040000
		WinLeft					=	0.225000
		WinTop					=	0.525000
		CaptionWidth		= 0.200000
		OnChange		    = DrawKeysChanged
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	c_DrawKeysCheckBox=DrawKeysBox
	
	
	Begin Object Class=GUIEditBox Name=MyBorder3
		WinWidth				=	0.980000
		WinHeight				=	0.040000
		WinLeft					=	0.010000
		WinTop					=	0.595000
		bReadOnly				= true
		bTabStop				=	false
		bNeverFocus			= true
	End Object
	b_Properties=MyBorder3
	
	Begin Object Class=moComboBox Name=ProfileComboBox
		WinWidth				=	0.295000
		WinHeight				=	0.040000
		WinLeft					=	0.375000
		WinTop					=	0.665000
		OnChange		    = ProfileChanged
		bReadOnly				= true
		bBoundToParent 	= false
		bScaleToParent 	= false
	End Object
	c_ProfileComboBox=ProfileComboBox
	
	Begin Object Class=GUILabel Name=SteeringLabel
		TextColor				= (R=255,G=255,B=255,A=255)
		WinWidth				=	0.400000
		WinHeight				=	0.040000
		WinLeft					=	0.010000
		WinTop					= 0.715000
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	l_SteeringLabel=SteeringLabel
	
	Begin Object Class=GUILabel Name=SteeringValueLabel
		TextColor				= (R=255,G=255,B=255,A=255)
		WinWidth				=	0.100000
		WinHeight				=	0.040000
		WinLeft					=	0.890000
		WinTop					= 0.715000
		TextAlign				= TXTA_Right
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	l_SteeringValueLabel=SteeringValueLabel
		
	Begin Object Class=GUISlider Name=SteeringSlider
		MinValue				= 0.500000
		MaxValue				= 1.500000
		WinTop					= 0.745000
		WinHeight				=	0.040000
		WinLeft					= 0.010000
		WinWidth				= 0.980000
		OnChange				= SteeringSliderChanged
	End Object
	sl_Steering=SteeringSlider
 
 
	Begin Object Class=GUILabel Name=BrakingLabel
		TextColor				= (R=255,G=255,B=255,A=255)
		WinWidth				=	0.400000
		WinHeight				=	0.040000
		WinLeft					=	0.010000
		WinTop					= 0.795000
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	l_BrakingLabel=BrakingLabel
	
	Begin Object Class=GUILabel Name=BrakingValueLabel
		TextColor				= (R=255,G=255,B=255,A=255)
		WinWidth				=	0.100000
		WinHeight				=	0.040000
		WinLeft					=	0.890000
		WinTop					= 0.795000
		TextAlign				= TXTA_Right
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	l_BrakingValueLabel=BrakingValueLabel
	
	Begin Object Class=GUISlider Name=BrakingSlider
		MinValue				= 0.500000
		MaxValue				= 1.500000
		WinTop					= 0.825000
		WinHeight				=	0.040000
		WinLeft					= 0.010000
		WinWidth				= 0.980000
		OnChange				= BrakingSliderChanged
	End Object
	sl_Braking=BrakingSlider
		
	Begin Object Class=GUILabel Name=BouncingLabel
		TextColor				= (R=255,G=255,B=255,A=255)
		WinWidth				=	0.400000
		WinHeight				=	0.040000
		WinLeft					=	0.010000
		WinTop					= 0.875000
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	l_BouncingLabel=BouncingLabel
	
	Begin Object Class=GUILabel Name=BouncingValueLabel
		TextColor				= (R=255,G=255,B=255,A=255)
		WinWidth				=	0.100000
		WinHeight				=	0.040000
		WinLeft					=	0.890000
		WinTop					= 0.875000
		TextAlign				= TXTA_Right
		bBoundToParent 	= False
		bScaleToParent 	= False
	End Object
	l_BouncingValueLabel=BouncingValueLabel
	
	Begin Object Class=GUISlider Name=BouncingSlider
		MinValue				= 0.500000
		MaxValue				= 1.500000
		WinTop					= 0.905000
		WinHeight				=	0.040000
		WinLeft					= 0.010000
		WinWidth				= 0.980000
		OnChange				= BouncingSliderChanged
	End Object
	sl_Bouncing=BouncingSlider
}