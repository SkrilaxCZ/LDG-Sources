class UTComp_Menu_MainMenu extends PopupPageBase;

var automated array<GUIButton> UTCompMenuButtons;
var array<class<UTComp_Menu_MainMenu> > UTCompMenus;
var automated GUITabControl c_Main;
var automated FloatingImage i_FrameBG2;

function bool InternalOnClick(GUIComponent C)
{
	local int i;
	
	for (i = 0; i < UTCompMenuButtons.Length; i++)
	{
		if (C == UTCompMenuButtons[i])
		{
			PlayerOwner().ClientReplaceMenu(string(UTCompMenus[i]));
			break;
		}
	}
	
  return false;
}

function OnClose(optional bool bCancelled)
{
   if(PlayerOwner().IsA('UTComp_xPlayer'))
   {
      UTComp_xPlayer(PlayerOwner()).ReSkinAll();
      UTComp_xPlayer(PlayerOwner()).InitializeScoreboard();
      UTComp_xPlayer(PlayerOwner()).MatchHudColor();
   }
   super.OnClose(bCancelled);
}

defaultproperties
{
	Begin Object class=GUIButton name=SkinModelButton
		Caption="Skins/Models"
		WinTop=0.135000
		WinLeft=0.11250000
		WinWidth=0.180000
		WinHeight=0.060000
		OnClick=InternalOnClick
	End Object
	UTCompMenuButtons(0)=GUIButton'SkinModelButton'
	UTCompMenus(0)=class'UTComp_Menu_BrightSkins'
	
	Begin Object class=GUIButton name=ColoredNameButton
		Caption="Colored Names"
		WinTop=0.135000
		WinLeft=0.31250000
		WinWidth=0.180000
		WinHeight=0.060000
		OnClick=InternalOnClick
	End Object
	UTCompMenuButtons(1)=GUIButton'ColoredNameButton'
	UTCompMenus(1)=class'UTComp_Menu_ColorNames'
	
	Begin Object class=GUIButton name=OverlayButton
		Caption="Team Overlay"
		WinTop=0.135000
		WinLeft=0.51250000
		WinWidth=0.180000
		WinHeight=0.060000
		OnClick=InternalOnClick
	End Object
	UTCompMenuButtons(2)=GUIButton'OverlayButton'
	UTCompMenus(2)=class'UTComp_Menu_TeamOverlay'
	
	Begin Object class=GUIButton name=CrosshairButton
		Caption="Crosshairs"
		WinTop=0.135000
		WinLeft=0.71250000
		WinWidth=0.180000
		WinHeight=0.060000
		OnClick=InternalOnClick
	End Object
	UTCompMenuButtons(3)=GUIButton'CrosshairButton'
	UTCompMenus(3)=class'UTComp_Menu_Crosshairs'
	
	Begin Object class=GUIButton name=HitsoundButton
		Caption="Hitsounds"
		WinTop=0.205000
		//WinLeft=0.11250000
		WinLeft=0.21250000
		WinWidth=0.180000
		WinHeight=0.060000
		OnClick=InternalOnClick
	End Object
	UTCompMenuButtons(4)=GUIButton'HitsoundButton'
	UTCompMenus(4)=class'UTComp_Menu_Hitsounds'
		
	Begin Object class=GUIButton name=AutoDemoButton
		Caption="Auto Demo/SS"
		WinTop=0.205000
		//WinLeft=0.31250000
		WinLeft=0.41250000
		WinWidth=0.180000
		WinHeight=0.060000
		OnClick=InternalOnClick
	End Object
	UTCompMenuButtons(5)=GUIButton'AutoDemoButton'
	UTCompMenus(5)=class'UTComp_Menu_AutoDemoSS'
	
	Begin Object class=GUIButton name=MiscButton
		Caption="Misc"
		WinTop=0.205000
		//WinLeft=0.51250000
		WinLeft=0.61250000
		WinWidth=0.180000
		WinHeight=0.060000
		OnClick=InternalOnClick
	End Object
	UTCompMenuButtons(6)=GUIButton'MiscButton'
	UTCompMenus(6)=class'UTComp_Menu_Miscellaneous'
	
	// Jukebox is on hold right now
	
	//Begin Object class=GUIButton name=JukeboxButton
	//	Caption="Jukebox"
	//	WinTop=0.205000
	//	WinLeft=0.71250000
	//	WinWidth=0.180000
	//	WinHeight=0.060000
	//	OnClick=InternalOnClick
	//End Object
	//UTCompMenuButtons(7)=GUIButton'JukeboxButton'
	//UTCompMenus(7)=class'UTComp_Menu_Jukebox'
	
	Begin Object Class=GUITabControl Name=LoginMenuTC
		bFillSpace=True
		bDockPanels=True
		TabHeight=0.08
		BackgroundStyleName=""
		WinWidth=0.725325
		WinHeight=0.208177
		WinLeft=0.134782
		WinTop=0.072718
		bScaleToParent=True
		bAcceptsInput=True
		OnActivate=LoginMenuTC.InternalOnActivate
	End Object
	c_Main=GUITabControl'LoginMenuTC'
	
	Begin Object Class=FloatingImage Name=FloatingFrameBackground
		Image=Texture'2K4Menus.NewControls.Display99'
		ImageStyle=ISTY_Stretched
		ImageRenderStyle=MSTY_Normal
		WinTop=0.100000
		WinLeft=0.0750000
		WinWidth=0.850000
		WinHeight=0.750000
		bBoundToParent=False
		bScaleToParent=False
		RenderWeight = 0.01
		DropShadowX=0
		DropShadowY=0
	End Object
	i_FrameBG=FloatingImage'FloatingFrameBackground'
	
	Begin Object Class=FloatingImage Name=FloatingFrameBackground2
		Image=Texture'2K4Menus.NewControls.Display95'
		ImageStyle=ISTY_Stretched
		ImageRenderStyle=MSTY_Normal
		WinTop=0.270000
		WinLeft=0.0750000
		WinWidth=0.850000
		WinHeight=0.580000
		bBoundToParent=False
		bScaleToParent=False
		RenderWeight = 0.02
		DropShadowX=0
		DropShadowY=0
	End Object
	i_FrameBG2=FloatingImage'FloatingFrameBackground2'

	bRequire640x480=True
	bAllowedAsLast=True
	WinWidth=1.000000
	WinHeight=0.804690
	WinLeft=0.000000
	WinTop=0.114990
	bPersistent=true
}
