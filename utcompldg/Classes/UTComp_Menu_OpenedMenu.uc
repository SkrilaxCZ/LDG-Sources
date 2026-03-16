class UTComp_Menu_OpenedMenu extends UTComp_Menu_MainMenu;

var automated array<GUILabel> l_Mode;
var automated GUIImage i_UTCompLogo;

var color GoldColor;

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	l_Mode[3].Caption="UTComp Version" $ class'GameInfo'.Static.MakeColorCode(GoldColor) $ " " $ class'MutUTComp'.default.Version;
	l_Mode[4].Caption=class'Gameinfo'.Static.MakeColorCode(GoldColor)$"Visit www.ldg-gaming.eu for updates.";
	
	Super.InitComponent(MyController, MyOwner);
}

event Opened(GUIComponent Sender)
{
	local UTComp_SRI UTCompSRI;
	
	Super.Opened(Sender);
	UTCompSRI = UTComp_xPlayer(PlayerOwner()).UTCompSRI;
	
	if (UTCompSRI == None)
		return;
	
	if (UTCompSRI.EnableBrightSkinsMode == 1)
		l_Mode[0].Caption = class'GameInfo'.Static.MakeColorCode(GoldColor) $ "Brightskins Mode:" $ class'GameInfo'.Static.MakeColorCode(WhiteColor) $ "  Brightskins Disabled";
	else if (UTCompSRI.EnableBrightSkinsMode == 2)
		l_Mode[0].Caption = class'GameInfo'.Static.MakeColorCode(GoldColor) $ "Brightskins Mode:" $ class'GameInfo'.Static.MakeColorCode(WhiteColor) $ "  Bright Epic Style Skins";
	else if (UTCompSRI.EnableBrightSkinsMode == 3)
		l_Mode[0].Caption = class'GameInfo'.Static.MakeColorCode(GoldColor) $ "Brightskins Mode:" $ class'GameInfo'.Static.MakeColorCode(WhiteColor) $ "  UTComp Style Skins";
	
	if (UTCompSRI.EnableHitSoundsMode == 0)
		l_Mode[1].Caption = class'GameInfo'.Static.MakeColorCode(GoldColor) $ "Hitsounds Mode:" $ class'GameInfo'.Static.MakeColorCode(WhiteColor) $ "  Disabled";
	else if (UTCompSRI.EnableHitSoundsMode == 1)
		l_Mode[1].Caption = class'GameInfo'.Static.MakeColorCode(GoldColor) $ "Hitsounds Mode:" $ class'GameInfo'.Static.MakeColorCode(WhiteColor) $ "  Line Of Sight";
	else if (UTCompSRI.EnableHitSoundsMode == 2)
		l_Mode[1].Caption = class'GameInfo'.Static.MakeColorCode(GoldColor) $ "Hitsounds Mode:" $ class'GameInfo'.Static.MakeColorCode(WhiteColor) $ "  Everywhere";
	
	if(UTCompSRI.bEnableDoubleDamage)
		l_Mode[2].Caption = class'GameInfo'.Static.MakeColorCode(GoldColor) $ "Double Damage Mode:" $ class'GameInfo'.Static.MakeColorCode(WhiteColor) $ " Enabled";
	else
		l_Mode[2].Caption = class'GameInfo'.Static.MakeColorCode(GoldColor) $ "Double Damage Mode:" $ class'GameInfo'.Static.MakeColorCode(WhiteColor) $ " Disabled";
}


DefaultProperties
{
	Begin Object Class=GUILabel Name=BrightSkinsModeLabel
		TextColor=(B=255,G=255,R=255)
		WinTop=0.535
		WinWidth=1.000
		WinHeight=0.050
		WinLeft=0.000
		TextAlign=TXTA_Center
	End Object
	l_Mode(0)=GUILabel'BrightSkinsModeLabel'
	
	Begin Object Class=GUILabel Name=HitSoundsModeLabel
		TextColor=(B=255,G=255,R=255)
		WinTop=0.500
		WinWidth=1.000
		WinLeft=0.000
		WinHeight=0.050
		TextAlign=TXTA_Center
	End Object
	l_Mode(1)=GUILabel'HitSoundsModeLabel'
		
	Begin Object Class=GUILabel Name=AmpModeLabel
		TextColor=(B=255,G=255,R=255)
		WinTop=0.570
		WinWidth=1.000
		WinLeft=0.000
		WinHeight=0.050
		TextAlign=TXTA_Center
	End Object
	l_Mode(2)=GUILabel'AmpModeLabel'
	
	Begin Object Class=GUILabel Name=VersionLabel
		TextColor=(B=255,G=255,R=255)
		WinWidth=1.000
		WinHeight=0.050
		WinLeft=0.000
		WinTop=0.417
		TextAlign=TXTA_Center
	End Object
	l_Mode(3)=GUILabel'VersionLabel'
	
	Begin Object Class=GUILabel Name=NewVersions
		TextColor=(B=255,G=255,R=255)
		WinWidth=1.000
		WinHeight=0.050
		WinLeft=0.000
		WinTop=0.728
		TextAlign=TXTA_Center
	End Object
	l_Mode(4)=GUILabel'NewVersions'
	
	Begin Object Class=GUILabel Name=ServerSetLabel
		WinWidth=1.000
		WinHeight=0.0495
		WinLeft=0.000
		WinTop=0.455
		TextColor=(B=0,G=200,R=230)
		Caption = "------Server Settings------"
		TextAlign=TXTA_Center
	End Object
	l_Mode(5)=GUILabel'ServerSetLabel'
	
	Begin Object class=GUIImage name=UTCompLogo
		ImageStyle=ISTY_Scaled
		ImageRenderStyle=MSTY_Alpha
		WinWidth=0.375
		WinHeight=0.125
		WinLeft=0.3125
		WinTop=0.307
		Image=Texture'UTCompLogo'
	End Object
	i_UTCompLogo=GUIImage'UTCompLogo'
		
	GoldColor=(B=0,G=200,R=230)
}
