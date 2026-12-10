//=============================================================================
// ConfigMenuBase
//
// Base class of configuration menus for BW.
//
// by DarkCarnivour and Azarael
//=============================================================================
class ConfigMenuBase extends UT2K4GUIPage;

var BC_TextFit			TextFit;		// keeps the text fitting at every resolution
var class<BC_GameStyle>		ConfiguredStyle;

var automated GUIImage		MyBlack, MyBack;
var automated GUILabel		l_Hint;			// the hint of the control under the mouse, or of the one with focus
var automated GUIButton		BDone, BCancel, BReset, BDefault, BPurge;
var() localized string		PrefsCaptions[3];
var automated GUIButton		BPrefs;			// your own Preferences, at the right end of the tab row
var automated GUIHeader		MyHeader;
var automated GUITabControl	c_Tabs;

var() localized string		HeaderCaption;
var() bool					bStyleInHeader;	// the menu sets up a game style, and the header names it
var() localized string		ResetHintFormat, DefaultsHintFormat, DiscardQuestion;
var BC_ClickConfirm			Confirm;		// DEFAULTS takes two clicks
var bool					bAddingTabs;	// the first tab added activates itself: not a tab the player chose
var GUIPage					HiddenParent;	// the config menu this one was opened from, hidden while this is open

// Opened from another config menu (Preferences from Configuration's Game tab): its background lets
// that menu show through, so it is hidden until this one closes
event Opened(GUIComponent Sender)
{
	Super.Opened(Sender);
	if (ConfigMenuBase(ParentPage) != None && ParentPage.bVisible)
	{
		HiddenParent = ParentPage;
		HiddenParent.bVisible = false;	// the page only: its controls keep their own visibility
	}
}

event Closed(GUIComponent Sender, bool bCancelled)
{
	if (HiddenParent != None)
	{
		HiddenParent.bVisible = true;
		HiddenParent = None;
	}
	Super.Closed(Sender, bCancelled);
}

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	local string LastTab;

    Super.InitComponent(MyController, MyOwner);

	TextFit = class'BC_TextFit'.static.Attach(self);
	Confirm = new class'BC_ClickConfirm';
	MyHeader.DockedTabs = c_Tabs;
	l_Hint.OnDraw = DrawHint;
	BPrefs.SetVisibility(bStyleInHeader);
	BPrefs.OnDraw = SkipDraw;
	c_Tabs.OnRendered = DrawPrefs;

	LastTab = class'BC_MenuMemory'.static.GetLastTab(string(Class.Name));
	bAddingTabs = true;
	AddTabs();
	bAddingTabs = false;

	// back on the tab last used
	if (LastTab != "")
		c_Tabs.ActivateTabByName(LastTab, true);
}

function AddTabs();

function InternalOnChange(GUIComponent Sender)
{
    if (GUITabButton(Sender)==none)
        return;

	if (bStyleInHeader && GetGameStyle() != None)
		MyHeader.SetCaption(HeaderCaption@"("$GetGameStyle().default.StyleName$")"@"|"@GUITabButton(Sender).Caption);
	else
		MyHeader.SetCaption(HeaderCaption@"|"@GUITabButton(Sender).Caption);
	SetScopeHints(GUITabButton(Sender).Caption);
	Confirm.Disarm();
	if (!bAddingTabs)
		class'BC_MenuMemory'.static.SetLastTab(string(Class.Name), GUITabButton(Sender).Caption);
}

// RESET and DEFAULTS act on the tab shown. A tab can say more about what that covers (on Evolution it's every slot)
function SetScopeHints(string TabCaption)
{
	local ConfigTabBase Tab;
	local string More;

	Tab = ConfigTabBase(c_Tabs.ActiveTab.MyPanel);
	if (Tab != None)
		More = Tab.ScopeNote();
	BReset.SetHint(Repl(ResetHintFormat, "%t", TabCaption));
	BDefault.SetHint(Repl(DefaultsHintFormat, "%t", TabCaption) @ More);
}

// The nearest hint going up from C, not past this page
function string HintOf(GUIComponent C)
{
	while (C != None && C != self)
	{
		if (C.Hint != "")
			return C.Hint;
		C = C.MenuOwner;
	}
	return "";
}

function bool SkipDraw(Canvas C)
{
	return true;
}

// The tab row's background covers anything put on it, so My Preferences is drawn here once the row is done.
// It takes the room after the last tab, with the longest caption that fits there.
function DrawPrefs(Canvas C)
{
	local GUITabButton Last;
	local float XL, YL, Left, Right, Top, Bottom;
	local string S;
	local int i;

	if (!BPrefs.bVisible || BPrefs.Style == None || c_Tabs.TabStack.Length == 0)
		return;
	Last = c_Tabs.TabStack[c_Tabs.TabStack.Length - 1];
	if (Last.Bounds[3] <= Last.Bounds[1])
		return;
	Right = c_Tabs.ActualLeft() + c_Tabs.ActualWidth() - 4;
	Top = Last.Bounds[1];
	Bottom = Last.Bounds[3];
	for (i = 0; i < ArrayCount(PrefsCaptions); i++)
	{
		S = PrefsCaptions[i];
		BPrefs.Style.TextSize(C, BPrefs.MenuState, S, XL, YL, BPrefs.FontScale);
		if (Right - XL - 12 >= Last.Bounds[2] + 4)
			break;
	}
	Left = FMax(Last.Bounds[2] + 4, Right - XL - 12);
	BPrefs.Caption = S;
	BPrefs.WinLeft = Left / Controller.ResX;
	BPrefs.WinWidth = (Right - Left) / Controller.ResX;
	BPrefs.WinTop = Top / Controller.ResY;
	BPrefs.WinHeight = (Bottom - Top) / Controller.ResY;
	BPrefs.Style.Draw(C, BPrefs.MenuState, Left, Top, Right - Left, Bottom - Top);
	BPrefs.Style.DrawText(C, BPrefs.MenuState, Left, Top, Right - Left, Bottom - Top, TXTA_Center, S, BPrefs.FontScale);
}

// Draws the hint line above the buttons. Long hints get cut at two lines; the tooltip still has all of it.
function bool DrawHint(Canvas C)
{
	local string S;
	local array<string> Lines;
	local float XL, YL, Y;
	local int i, n;

	if (Controller.ActivePage == self)
		S = HintOf(Controller.ActiveControl);
	if (S == "")
		S = HintOf(Controller.FocusedControl);
	if (S == "")
		return true;

	// Tooltips break lines on |
	S = Repl(Repl(S, "||", " "), "|", " ");
	C.Font = Controller.GetMenuFont("UT2SmallFont").GetFont(C.ClipX);
	C.WrapStringToArray(S, Lines, l_Hint.ActualWidth(), "|");
	C.TextSize("Wg", XL, YL);
	n = Clamp(int(l_Hint.ActualHeight() / YL), 1, 2);
	if (Lines.Length > n)
	{
		Lines.Length = n;
		Lines[n - 1] = Lines[n - 1] $ "...";
	}
	n = Lines.Length;

	C.DrawColor = l_Hint.TextColor;
	Y = l_Hint.ActualTop() + (l_Hint.ActualHeight() - n * YL) / 2;
	for (i = 0; i < n; i++)
	{
		C.TextSize(Lines[i], XL, YL);
		C.SetPos(l_Hint.ActualLeft() + (l_Hint.ActualWidth() - XL) / 2, Y + i * YL);
		C.DrawText(Lines[i]);
	}
	return true;
}

// Enter in a text box finishes typing there. Elsewhere it is OK.
function bool TypingInBox()
{
	return GUIEditBox(Controller.FocusedControl) != None && !GUIEditBox(Controller.FocusedControl).bReadOnly;
}

function bool InternalOnKeyEvent(out byte Key, out byte State, float delta)
{
	if (Key == 0x0D && State == 3 && TypingInBox())	// Enter
		return false;
	if (Key == 0x0D && State == 3)	// Enter
		return InternalOnClick(BDone);
	else if (Key == 0x1B && State == 3)	// Escape
		return InternalOnClick(BCancel);

	return false;
}

function bool InternalOnClick(GUIComponent Sender)
{
	if (Sender==BCancel) // CANCEL
	{
		// Ask first if anything would be lost
		if (HasChanges() && Controller.ShowQuestionDialog(DiscardQuestion, QBTN_YesNo, QBTN_No) != None)
			GUIQuestionPage(Controller.TopPage()).NewOnButtonClick = DiscardAnswer;
		else
			Controller.CloseMenu();
	}

	else if (Sender==BPurge) // ???
	{
		PurgeSettings();
		LoadSettings();
	}

	else if (Sender==BDone) // DONE
	{
		SaveSettings();
		Controller.CloseMenu();
	}

	else if (Sender==BPrefs)
		Controller.OpenMenu("BallisticProV55.ConfigMenu_Preferences");

	else if (Sender==BReset) // RESET
	{
		ConfigTabBase(c_Tabs.ActiveTab.MyPanel).LoadSettings();
	}
	
	else if (Sender==BDefault) // DEFAULTS
	{
		if (Confirm.Check(BDefault))
			ConfigTabBase(c_Tabs.ActiveTab.MyPanel).DefaultSettings();
	}

	return true;
}

// Yes closes the question and then this menu, without saving
function bool DiscardAnswer(byte bButton)
{
	Controller.CloseMenu(false);
	if (bButton == QBTN_Yes)
		Controller.CloseMenu();
	return false;
}

function bool HasChanges()
{
	local int i;

	for (i = 0; i < c_Tabs.TabStack.Length; ++i)
		if (ConfigTabBase(c_Tabs.TabStack[i].MyPanel) != None && ConfigTabBase(c_Tabs.TabStack[i].MyPanel).HasChanges())
			return true;
	return false;
}

function PurgeSettings()
{
	local int i;
	local array<CacheManager.WeaponRecord> Recs;
	local class<BallisticWeapon> Weap;

	class'CacheManager'.static.GetWeaponList(Recs);

	for (i=0;i<Recs.Length;i++)
	{
		Weap = class<BallisticWeapon>(DynamicLoadObject(Recs[i].ClassName, class'Class'));
		if (Weap != None)
			Weap.static.StaticClearConfig();
	}
	class'BallisticWeapon'.static.StaticClearConfig();
	class'BWBloodControl'.static.StaticClearConfig();
	class'BloodManager'.static.StaticClearConfig();
	class'AD_BloodDecal'.static.StaticClearConfig();
	class'Mut_Ballistic'.static.StaticClearConfig();
	class'BallisticMod'.static.StaticClearConfig();
	class'AD_ImpactDecal'.static.StaticClearConfig();
	class'BallisticPawn'.static.StaticClearConfig();
	class'Rules_Ballistic'.static.StaticClearConfig();
}

// Menus that are not opened for one style (ConfigMenu_Rules and ConfigMenu_Inventory themselves) set up the style in use
function class<BC_GameStyle> GetGameStyle()
{
	if (ConfiguredStyle == None)
		return class'BallisticGameStyles'.static.GetLocalStyle();
	return ConfiguredStyle;
}

function class<BC_GameStyle_Config> GetConfigStyle()
{
	return class<BC_GameStyle_Config>(GetGameStyle());
}

function LoadSettings()
{
	local int i;

	for (i = 0; i < c_Tabs.TabStack.Length; ++i)
	{
		ConfigTabBase(c_Tabs.TabStack[i].MyPanel).LoadSettings();
	}
}

function SaveSettings()
{
	local int i;

	for (i = 0; i < c_Tabs.TabStack.Length; ++i)
	{
		ConfigTabBase(c_Tabs.TabStack[i].MyPanel).SaveSettings();
	}
}

function DefaultSettings()
{
	local int i;

	for (i = 0; i < c_Tabs.TabStack.Length; ++i)
	{
		ConfigTabBase(c_Tabs.TabStack[i].MyPanel).DefaultSettings();
	}
}

defaultproperties
{
     // The game behind the menu shows through the panel without this
     Begin Object Class=GUIImage Name=BlackImage
         Image=Texture'Engine.MenuBlack'
         ImageStyle=ISTY_Stretched
         WinTop=0.020000
         WinLeft=0.115000
         WinWidth=0.770000
         WinHeight=0.960000
         RenderWeight=0.000500
     End Object
     MyBlack=GUIImage'BallisticProV55.ConfigMenuBase.BlackImage'

     Begin Object Class=GUILabel Name=HintLabel
         TextColor=(B=200,G=200,R=200)
         WinTop=0.843000
         WinLeft=0.120000
         WinWidth=0.760000
         WinHeight=0.050000
         RenderWeight=0.600000
     End Object
     l_Hint=GUILabel'BallisticProV55.ConfigMenuBase.HintLabel'

     Begin Object Class=GUIImage Name=BackImage
         Image=Texture'2K4Menus.NewControls.Display95'
         ImageStyle=ISTY_Stretched
         WinLeft=0.100000
         WinWidth=0.800000
         WinHeight=1.000000
         RenderWeight=0.001000
     End Object
     MyBack=GUIImage'BallisticProV55.ConfigMenuBase.BackImage'

     Begin Object Class=GUIButton Name=DoneButton
         Caption="OK"
         Hint="Save settings and exit menu."
         WinTop=0.900000
         WinLeft=0.200000
         WinWidth=0.100000
         TabOrder=0
         OnClick=ConfigMenuBase.InternalOnClick
         OnKeyEvent=DoneButton.InternalOnKeyEvent
     End Object
     bDone=GUIButton'BallisticProV55.ConfigMenuBase.DoneButton'

     Begin Object Class=GUIButton Name=CancelButton
         Caption="CANCEL"
         Hint="Close the menu without saving. If anything changed, it asks first."
         WinTop=0.900000
         WinLeft=0.700000
         WinWidth=0.100000
         TabOrder=1
         OnClick=ConfigMenuBase.InternalOnClick
         OnKeyEvent=CancelButton.InternalOnKeyEvent
     End Object
     bCancel=GUIButton'BallisticProV55.ConfigMenuBase.CancelButton'

     Begin Object Class=GUIButton Name=BResetButton
         Caption="RESET"
         Hint="Undo all changes."
         WinTop=0.900000
         WinLeft=0.375000
         WinWidth=0.100000
         TabOrder=1
         OnClick=ConfigMenuBase.InternalOnClick
         OnKeyEvent=BResetButton.InternalOnKeyEvent
     End Object
     bReset=GUIButton'BallisticProV55.ConfigMenuBase.BResetButton'

     Begin Object Class=GUIButton Name=BDefaultButton
         Caption="DEFAULTS"
         Hint="Load default settings."
         WinTop=0.900000
         WinLeft=0.525000
         WinWidth=0.100000
         TabOrder=1
         OnClick=ConfigMenuBase.InternalOnClick
         OnKeyEvent=BDefaultButton.InternalOnKeyEvent
     End Object
     bDefault=GUIButton'BallisticProV55.ConfigMenuBase.BDefaultButton'

     Begin Object Class=GUIButton Name=PrefsButton
         Caption="My Preferences"
         Hint="Your own settings on this PC: gameplay, visuals, crosshairs, blood and third person. They aren't part of the game style."
         FontScale=FNS_Small
         bVisible=False
         // DrawPrefs puts it after the last tab
         RenderWeight=0.600000
         TabOrder=4
         OnClick=ConfigMenuBase.InternalOnClick
         OnKeyEvent=PrefsButton.InternalOnKeyEvent
     End Object
     BPrefs=GUIButton'BallisticProV55.ConfigMenuBase.PrefsButton'

     Begin Object Class=GUIHeader Name=DaBeegHeader
         bUseTextHeight=True
         Caption="Ballistic Settings"
         FontScale=FNS_Medium
         WinLeft=0.100000
         WinWidth=0.800000
         WinHeight=1.000000
     End Object
     MyHeader=GUIHeader'BallisticProV55.ConfigMenuBase.DaBeegHeader'

     Begin Object Class=GUITabControl Name=PageTabs
         bDockPanels=True
         TabHeight=0.040000
         BackgroundStyleName="TabBackground"
         WinLeft=0.110000
         WinWidth=0.780000
         WinHeight=0.040000
         RenderWeight=0.490000
         TabOrder=3
         bAcceptsInput=True
         OnActivate=PageTabs.InternalOnActivate
         OnChange=ConfigMenuBase.InternalOnChange
     End Object
     c_Tabs=GUITabControl'BallisticProV55.ConfigMenuBase.PageTabs'

     //WIP
	 HeaderCaption="Ballistic Settings"
	 ResetHintFormat="Undo the changes on the %t tab since you last saved."
	 DefaultsHintFormat="Put everything on the %t tab back to how Ballistic Weapons comes. Takes two clicks, and nothing is saved until OK."
	 DiscardQuestion="Close without saving? Your changes will be lost."

     bRenderWorld=True
     bAllowedAsLast=True
     OnKeyEvent=ConfigMenuBase.InternalOnKeyEvent
     PrefsCaptions(0)="My Preferences"
     PrefsCaptions(1)="Preferences"
     PrefsCaptions(2)="Prefs"
}
