//=============================================================================
// ConfigTab_WeaponRules.
//
// Server side options which are used by all styles, even the fixed ones.
//
// by DarkCarnivour and Azarael
//=============================================================================
class ConfigTab_GameRules extends ConfigTabBase;

var automated moComboBox	co_InventoryMode;			//Choose Inventory Mode
var automated moCheckbox	ch_BrightPlayers;			//Bright Players
var automated moCheckbox	ch_ForceBWPawn;				//Force Ballistic Pawn
var automated moCheckbox	ch_PreCacheWeapons;			//Precache Weapons
var automated moCheckbox	ch_KillStreaks;				//Killstreaks
var automated moCheckbox	ch_NoRandomCamo;			//Disable Camo Randomizer
var automated GUILabel		l_ModeInfo;					// what the weapon spawning picked does
var automated GUIButton		bn_EditList;				// to that mode's list on Weapon Lists
var automated BWMenuSection	i_Weapons, i_Players, i_Loading;	// titled boxes round the rows

var() localized string		ModeInfo[6];				// for each weapon spawning mode
var() localized string		EditListFormat;
//==================================================================
// Settings & Defaults
//==================================================================

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	Super.InitComponent(MyController, MyOwner);

	SectionRow(i_Weapons, co_InventoryMode);
	SectionRow(i_Weapons, ch_KillStreaks);
	SectionRow(i_Weapons, ch_NoRandomCamo);
	SectionRow(i_Players, ch_BrightPlayers);
	SectionRow(i_Players, ch_ForceBWPawn);
	SectionRow(i_Loading, ch_PreCacheWeapons);
}

// The mode picked, said in words, and the way to its list. Melee has no list
function UpdateRows()
{
	local int Mode, List;

	Mode = co_InventoryMode.GetIndex();
	if (Mode >= 0 && Mode < ArrayCount(ModeInfo))
		l_ModeInfo.Caption = ModeInfo[Mode];
	else
		l_ModeInfo.Caption = "";
	List = class'ConfigTab_WeaponLists'.static.ListOfMode(Mode);
	bn_EditList.SetVisibility(List >= 0);
	if (List >= 0)
		bn_EditList.Caption = Repl(EditListFormat, "%l", class'ConfigTab_WeaponLists'.default.ListLabels[List]);
}

function LoadSettings()
{
	local class<BC_GameStyle> game_style;

	// RESET comes through here again
	if (co_InventoryMode.ItemCount() == 0)
	{
		co_InventoryMode.AddItem("Inventory" ,,string(0));
		co_InventoryMode.AddItem("Loadout" ,,string(1));
		co_InventoryMode.AddItem("Evolution Loadout",,string(2));
		co_InventoryMode.AddItem("Pickups" ,,string(3));
		co_InventoryMode.AddItem("Arena" ,,string(4));
		co_InventoryMode.AddItem("Melee" ,,string(5));
		co_InventoryMode.ReadOnly(True);
	}

	ch_PreCacheWeapons.Checked(class'Mut_Ballistic'.default.bPreloadMeshes);
	ch_ForceBWPawn.Checked(class'Mut_Ballistic'.default.bForceBallisticPawn);

	game_style = BaseMenu.GetGameStyle();

	if (game_style == None)
	{
		Log("ConfigTab_GameRules: Couldn't load: No compatible style found");
	}
	else 
	{
		co_InventoryMode.SetIndex(game_style.default.InventoryModeIndex);
		ch_KillStreaks.Checked(game_style.default.bKillstreaks);
		ch_BrightPlayers.Checked(game_style.default.bBrightPlayers);
		ch_NoRandomCamo.Checked(game_style.default.bNoRandomCamo);
	}
	UpdateRows();
}

function SaveSettings()
{
	local class<BC_GameStyle> game_style;

	if (!bInitialized)
		return;

	// stuff that's not game style relevant:
	class'Mut_Ballistic'.default.bPreloadMeshes				= ch_PreCacheWeapons.IsChecked();
    class'Mut_Ballistic'.default.bForceBallisticPawn		= ch_ForceBWPawn.IsChecked();
	class'Mut_Ballistic'.static.StaticSaveConfig();

	game_style = BaseMenu.GetGameStyle();

	if (game_style == None)
	{
		Log("ConfigTab_GameRules: Couldn't save: No compatible style found");
	}
	else 
	{
		game_style.default.InventoryModeIndex		= co_InventoryMode.GetIndex();
		game_style.default.bBrightPlayers			= ch_BrightPlayers.IsChecked();
		game_style.default.bKillstreaks				= ch_KillStreaks.IsChecked();
		game_style.default.bNoRandomCamo			= ch_NoRandomCamo.IsChecked();
		game_style.static.StaticSaveConfig();
	}
}

function DefaultSettings()
{
	local class<BC_GameStyle> game_style;

	game_style = BaseMenu.GetGameStyle();

	co_InventoryMode.SetIndex(0);
	// Pro and Tactical come with bright players
	ch_BrightPlayers.Checked(game_style == class'GameStyle_Pro' || game_style == class'GameStyle_Tactical');
	ch_ForceBWPawn.Checked(false);
	ch_PreCacheWeapons.Checked(true);
	ch_KillStreaks.Checked(true);
	ch_NoRandomCamo.Checked(false);
	UpdateRows();
}

function bool InternalOnClick(GUIComponent Sender)
{
	local int i;

	// Weapon Lists, on the list of the mode picked
	if (Sender == bn_EditList && BaseMenu != None)
	{
		for (i = 0; i < BaseMenu.c_Tabs.TabStack.Length; i++)
			if (ConfigTab_WeaponLists(BaseMenu.c_Tabs.TabStack[i].MyPanel) != None)
			{
				BaseMenu.c_Tabs.ActivateTab(BaseMenu.c_Tabs.TabStack[i], true);
				ConfigTab_WeaponLists(BaseMenu.c_Tabs.TabStack[i].MyPanel).ShowList(class'ConfigTab_WeaponLists'.static.ListOfMode(co_InventoryMode.GetIndex()));
				return true;
			}
	}

	return false;
}

defaultproperties
{	 
	Begin Object Class=BWMenuSection Name=WeaponsSection
		Caption="Weapons"
		WinTop=0.030000
		WinLeft=0.015000
		WinWidth=0.475000
		WinHeight=0.304000
	End Object
	i_Weapons=BWMenuSection'BallisticProV55.ConfigTab_GameRules.WeaponsSection'

	Begin Object Class=BWMenuSection Name=PlayersSection
		Caption="Players"
		WinTop=0.030000
		WinLeft=0.510000
		WinWidth=0.475000
		WinHeight=0.241000
	End Object
	i_Players=BWMenuSection'BallisticProV55.ConfigTab_GameRules.PlayersSection'

	Begin Object Class=BWMenuSection Name=LoadingSection
		Caption="Loading"
		WinTop=0.300000
		WinLeft=0.510000
		WinWidth=0.475000
		// the box's frame takes 62 px: one row needs this much room at 800x600
		WinHeight=0.200000
	End Object
	i_Loading=BWMenuSection'BallisticProV55.ConfigTab_GameRules.LoadingSection'

	 Begin Object Class=moComboBox Name=co_InventoryModeCombo
         ComponentJustification=TXTA_Left
         CaptionWidth=0.550000
         Caption="Weapon Spawning"
         OnCreateComponent=co_InventoryModeCombo.InternalOnCreateComponent
         IniOption="@Internal"
         IniDefault="High"
         Hint="How players get their weapons. What each way does is written under the Weapons box."
         WinTop=0.100000
         WinLeft=0.250000
		 WinHeight=0.040000
         OnChange=ConfigTab_GameRules.RowChanged
     End Object
     co_InventoryMode=moComboBox'co_InventoryModeCombo'

	 Begin Object Class=moCheckBox Name=ch_PreCacheCheck
         ComponentJustification=TXTA_Left
         CaptionWidth=0.900000
         Caption="Precache Weapons"
         OnCreateComponent=ch_PreCacheCheck.InternalOnCreateComponent
         IniOption="@Internal"
         Hint="Precache weapons at the start of the match."
         WinTop=0.1500000
         WinLeft=0.250000
         WinHeight=0.040000
     End Object
     ch_PreCacheWeapons=moCheckBox'BallisticProV55.ConfigTab_GameRules.ch_PreCacheCheck'
	 
	 Begin Object Class=moCheckBox Name=ch_BrightPlayersCheck
         ComponentJustification=TXTA_Left
         CaptionWidth=0.900000
         Caption="Bright Players"
         OnCreateComponent=ch_BrightPlayersCheck.InternalOnCreateComponent
         IniOption="@Internal"
         Hint="Makes players glow in the dark like normal UT2004. Only affects BW gametypes - standard gametypes have bright players already."
         WinTop=0.200000
         WinLeft=0.250000
         WinHeight=0.040000
     End Object
     ch_BrightPlayers=moCheckBox'BallisticProV55.ConfigTab_GameRules.ch_BrightPlayersCheck'

	 Begin Object Class=moCheckBox Name=ch_ForceBWPawnCheck
         ComponentJustification=TXTA_Left
         CaptionWidth=0.900000
         Caption="Force Ballistic Pawn"
         OnCreateComponent=ch_ForceBWPawnCheck.InternalOnCreateComponent
         IniOption="@Internal"
         Hint="BW mutators will try to force the Ballistic pawn even when game specific pawn is used.||WARNING: Can cause severe problems in some gametypes."
         WinTop=0.250000
         WinLeft=0.250000
         WinHeight=0.040000
     End Object
     ch_ForceBWPawn=moCheckBox'BallisticProV55.ConfigTab_GameRules.ch_ForceBWPawnCheck'

	 Begin Object Class=moCheckBox Name=ch_KillStreaksCheck
         ComponentJustification=TXTA_Left
         CaptionWidth=0.900000
         Caption="Killstreaks"
         OnCreateComponent=ch_KillStreaksCheck.InternalOnCreateComponent
         IniOption="@Internal"
         Hint="Enables killstreaks. Configured via the Loadout tab."
         WinTop=0.300000
         WinLeft=0.250000
         WinHeight=0.040000
     End Object
     ch_KillStreaks=moCheckBox'BallisticProV55.ConfigTab_GameRules.ch_KillStreaksCheck'

	 Begin Object Class=moCheckBox Name=ch_NoRandomCamoCheck
         ComponentJustification=TXTA_Left
         CaptionWidth=0.900000
         Caption="No Random Camos/Layouts"
         OnCreateComponent=ch_NoRandomCamoCheck.InternalOnCreateComponent
         IniOption="@Internal"
         Hint="Generated guns will come with the basic variant."
         WinTop=0.350000
         WinLeft=0.250000
         WinHeight=0.040000
     End Object
     ch_NoRandomCamo=moCheckBox'BallisticProV55.ConfigTab_GameRules.ch_NoRandomCamoCheck'

	Begin Object Class=GUILabel Name=ModeInfoLabel
		bMultiLine=True
		TextFont="UT2SmallFont"
		TextColor=(B=255,G=255,R=255)
		VertAlign=TXTA_Left
		WinTop=0.350000
		WinLeft=0.025000
		WinWidth=0.455000
		WinHeight=0.130000
	End Object
	l_ModeInfo=GUILabel'BallisticProV55.ConfigTab_GameRules.ModeInfoLabel'

	Begin Object Class=GUIButton Name=EditListButton
		Hint="Go to the Weapon Lists tab, on the list this way of spawning uses."
		WinTop=0.490000
		WinLeft=0.015000
		WinWidth=0.475000
		WinHeight=0.060000
		TabOrder=0
		OnClick=ConfigTab_GameRules.InternalOnClick
		OnKeyEvent=EditListButton.InternalOnKeyEvent
	End Object
	bn_EditList=GUIButton'BallisticProV55.ConfigTab_GameRules.EditListButton'

	ModeInfo(0)="Inventory: everyone picks their starting weapons from the Inventory list, as many as fit in a limited inventory space."
	ModeInfo(1)="Loadout: everyone picks their starting weapons from the Loadout list, one from each of its 5 slots."
	ModeInfo(2)="Evolution: like Loadout, but the better weapons unlock as you play well enough (time played, frags, accuracy), set per weapon."
	ModeInfo(3)="Pickups: weapons spawn in the map's own pickup spots, swapped for the Ballistic weapons on the Pickup Swaps list."
	ModeInfo(4)="Arena gives everyone one weapon from the Arena list, with the option of multiple or random weapons."
	ModeInfo(5)="Melee: only melee weapons spawn. Break some bones!"
	EditListFormat="Edit the %l list"
}