//=============================================================================
// ConfigTabBase
//
// Base class of configuration menu tabs for BW.
// Provides the save/load interface.
//
// by Azarael
//=============================================================================
class ConfigTabBase extends UT2K4TabPanel;

var ConfigMenuBase     		BaseMenu;
var bool                    bInitialized;
var bool                    bRowsFixed;		// The game style has this tab's rules fixed
var string					LoadedState;	// SettingsState() as loaded or saved. CANCEL asks first when it's changed

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	Super.InitComponent(MyController, MyOwner);
	
	if (ConfigMenuBase(Controller.ActivePage) != None)
        BaseMenu = ConfigMenuBase(Controller.ActivePage);
}

function ShowPanel(bool bShow)
{
    super.ShowPanel(bShow);

    if (!bInitialized)
	{
		InitializeConfigTab();
		LoadSettings();
		bInitialized = true;
		MarkSaved();
	}
}

//==================================================================
// Unsaved changes
//==================================================================

function MarkSaved()
{
	LoadedState = SettingsState();
}

function bool HasChanges()
{
	return bInitialized && SettingsState() != LoadedState;
}

// Everything the tab would save as text. That's its rows plus what it keeps off screen (HiddenState)
function string SettingsState()
{
	return ControlsState(self) $ "#" $ HiddenState();
}

// What a tab keeps that its rows don't show, like the lists of the slots not shown
function string HiddenState()
{
	return "";
}

// Rows that only pick what is shown, or hold a name being typed, are no settings
function bool IsViewOnly(GUIComponent C)
{
	return false;
}

function string ControlsState(GUIMultiComponent M)
{
	local int i;
	local GUIComponent C;
	local string S;
	local array<string> Names;

	for (i = 0; i < M.Controls.Length; i++)
	{
		C = M.Controls[i];
		// a tab inside this one has its own state
		if (ConfigTabBase(C) != None || IsViewOnly(C))
			continue;
		if (BC_WeaponListEditor(C) != None)
		{
			BC_WeaponListEditor(C).GetChosen(Names);
			S = S $ JoinNames(Names) $ "/" $ BC_WeaponListEditor(C).GetTypeMask() $ ";";
		}
		else if (GUIMenuOption(C) != None)
			S = S $ GUIMenuOption(C).GetComponentValue() $ ";";
		else if (GUIComboBox(C) != None)
			S = S $ GUIComboBox(C).GetText() $ ";";
		else if (GUICheckBoxButton(C) != None)
			S = S $ GUICheckBoxButton(C).bChecked $ ";";
		else if (GUIEditBox(C) != None)
			S = S $ GUIEditBox(C).GetText() $ ";";
		else if (GUIMultiComponent(C) != None)
			S = S $ ControlsState(GUIMultiComponent(C));
	}
	return S;
}

static function string JoinNames(array<string> Names)
{
	local int i;
	local string S;

	for (i = 0; i < Names.Length; i++)
		S = S $ Names[i] $ ",";
	return S;
}

//==================================================================
// Sections
//==================================================================

// A row of a section: caption on the left, its control lined up on the right with the other rows'
function SectionRow(GUISectionBackground Section, GUIComponent Comp)
{
	local GUIMenuOption Option;

	Option = GUIMenuOption(Comp);
	if (Option != None)
	{
		Option.LabelJustification = TXTA_Left;
		Option.ComponentJustification = TXTA_Right;
		Option.WinHeight = 0.045;
		if (moCheckBox(Option) != None)
			Option.CaptionWidth = 0.9;
		else if (moFloatEdit(Option) != None || moNumericEdit(Option) != None)
			Option.CaptionWidth = 0.7;
		else
			Option.CaptionWidth = 0.56;
	}
	Section.ManageComponent(Comp);
}

function InitializeConfigTab()
{

}

//==================================================================
// Settings & Defaults
//==================================================================

function LoadSettings();

function DefaultSettings();

// What RESET and DEFAULTS cover on this tab, past the rows shown (added to their hints)
function string ScopeNote()
{
	return "";
}

function SaveSettings();

//==================================================================
// Rows that don't apply
//==================================================================

// Greys out a row that means nothing as things are set. It keeps its value, and is saved with it
function SetRowEnabled(GUIComponent Comp, bool bEnable)
{
	if (bEnable)
		Comp.EnableMe();
	else
		Comp.DisableMe();
}

// Rows that depend on another row. A tab calls this as it loads and after its defaults
function UpdateRows();

// The OnChange of a row that others depend on
function RowChanged(GUIComponent Sender)
{
	if (bInitialized)
		UpdateRows();
}

// A tab of a game style's rules, under a style that has them fixed: it can change nothing, so it saves nothing
function DisableStyleRows()
{
	local int i;

	for (i = 0; i < Controls.Length; i++)
		Controls[i].DisableMe();

	bRowsFixed = true;
}

// A tab refuses a click if it has nothing to focus, and with every row greyed out it hasn't
function bool FocusFirst(GUIComponent Sender)
{
	if (Super.FocusFirst(Sender))
		return true;

	return bRowsFixed;
}

defaultproperties
{
}