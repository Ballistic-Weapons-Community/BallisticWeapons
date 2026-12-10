//=============================================================================
// BC_WeaponListEditor
//
// The weapon chooser of the Ballistic settings menus: spare weapons on the
// left, the chosen ones on the right (each with a search row), buttons between.
// ADD > / < REMOVE move the selected weapon, ALL > adds every weapon the
// search shows (ADD SHOWN > while searching), < EMPTY empties the chosen list;
// double click, drag and the keys (Enter or Right adds, Delete or Left takes
// out) move weapons too. In an ordered list (bOrdered) UP / DOWN or dragging
// inside the chosen list move a weapon, and ADD puts it after the selected one.
//
// The owner fills the catalogue (AddSection / AddWeapon, in the order shown),
// sets the chosen class names, and reads them back with GetChosen.
// OnChosenChanged tells it the choice changed, OnWeaponSelected which weapon
// was picked in either list (for an icon, a description, edit boxes).
//=============================================================================
class BC_WeaponListEditor extends GUIPanel
	dependson(BC_WeaponInfoCache);

struct CatalogueEntry
{
	var string	Name;
	var string	ClassName;
	var bool	bSection;
	var Object	Data;
};

var array<CatalogueEntry>	Catalogue;		// every weapon that can be chosen, in the order shown, with headings
var array<string>			Chosen;			// class names of the chosen weapons, in their order
var() bool					bOrdered;		// the order matters: UP / DOWN, ADD after the selected weapon
var() bool					bNumbered;		// the chosen list shows numbers (1. Name)
var() int					MaxChosen;		// 0: no limit
var() localized string		ChosenCaption;	// shown with the count: "In Play (16)"
var() localized string		AllCaption, AllHint, ShownCaption, ShownHint;
var() localized string		AddedText, MatchesText, FullText;
var string					FillNote;		// what the last FILL did, after the count until the next change
var() localized string		MissingText;	// a chosen weapon the game doesn't have
var array<CacheManager.WeaponRecord>	Installed;	// every weapon the game has, for chosen ones the catalogue leaves out
var bool					bHaveInstalled;

var automated GUIImage		i_Spare, i_Chosen;		// the frames behind the lists
var automated GUILabel		l_Spare, l_Chosen;
var automated GUIListBox	lb_Spare, lb_Chosen;
var automated GUIButton		b_Add, b_Remove, b_All, b_None, b_Up, b_Down;

var BC_ClickConfirm		Confirm;		// EMPTY takes two clicks
var BC_ListSearch			Search, ChosenSearch;	// the search rows over the two lists
var bool					bRebuilding;

var BC_WeaponTypeRow		TypeRow;		// EnableTypes: the type check boxes and FILL BY TYPE over the lists
var array<GUIComponent>	Below;			// what EnableTypes moved down, with where it put each
var array<float>		BelowTop, BelowHeight;
var array<byte>			BelowStretch;	// reaches the bottom: it gets taller when the type row gets shorter
var float				TypeGrew;		// how much taller than asked the type row is now
var array<int>				TypeOrder;		// an ordered list fills by these types, first to last (BC_WeaponTypes.Fill)

delegate OnChosenChanged(BC_WeaponListEditor Sender);
delegate OnWeaponSelected(BC_WeaponListEditor Sender, string ClassName);
delegate OnTypesChanged(BC_WeaponListEditor Sender, int Mask);

//=============================================================================
// Setup
//=============================================================================
function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	Super.InitComponent(MyController, MyOwner);

	lb_Spare.List.bSorted = false;
	lb_Chosen.List.bSorted = false;
	lb_Spare.List.OnKeyEvent = ListKeyEvent;
	lb_Chosen.List.OnKeyEvent = ListKeyEvent;
	lb_Spare.List.OnDblClick = ListDblClick;
	lb_Chosen.List.OnDblClick = ListDblClick;
	lb_Spare.List.OnChange = ListChange;
	lb_Chosen.List.OnChange = ListChange;

	lb_Spare.List.bDropSource = true;
	lb_Spare.List.bDropTarget = true;
	lb_Spare.List.OnDragDrop = ListDragDrop;
	lb_Spare.List.OnBeginDrag = lb_Spare.List.InternalOnBeginDrag;
	lb_Spare.List.OnEndDrag = ListEndDrag;
	lb_Chosen.List.bDropSource = true;
	lb_Chosen.List.bDropTarget = true;
	lb_Chosen.List.OnDragDrop = ListDragDrop;
	lb_Chosen.List.OnBeginDrag = lb_Chosen.List.InternalOnBeginDrag;
	lb_Chosen.List.OnEndDrag = ListEndDrag;

	if (!bOrdered)
	{
		b_Up.SetVisibility(false);
		b_Down.SetVisibility(false);
	}

	Search = class'BC_ListSearch'.static.Create(self, lb_Spare, lb_Spare.List, 0.065);
	if (Search != None)
	{
		Search.OnRowFitted = LevelLists;
		Search.OnFiltered = UpdateButtons;
	}
	ChosenSearch = class'BC_ListSearch'.static.Create(self, lb_Chosen, lb_Chosen.List, 0.065);
	if (ChosenSearch != None)
		ChosenSearch.OnFiltered = UpdateButtons;

	// the first rows of both lists side by side
	lb_Chosen.WinTop = lb_Spare.WinTop;
	lb_Chosen.WinHeight = lb_Spare.WinHeight;
}

// Showing the tab this is on shows every control on it: UP and DOWN only for an ordered list,
event SetVisibility(bool bIsVisible)
{
	Super.SetVisibility(bIsVisible);
	if (bIsVisible && !bOrdered)
	{
		b_Up.SetVisibility(false);
		b_Down.SetVisibility(false);
	}
	// and the type boxes only when their row is open
	if (bIsVisible && TypeRow != None)
		TypeRow.ShowFold();
}

// The weapon type check boxes and FILL BY TYPE in a row over the lists, which give up that much height.
// RowHeight is a part of this panel's height; Rows 1 or 2.
function EnableTypes(optional float RowHeight, optional int Rows)
{
	local array<GUIComponent> Before;
	local int i;

	if (TypeRow != None)
		return;
	if (RowHeight <= 0)
		RowHeight = 0.09;

	Before = Controls;
	TypeRow = class'BC_WeaponTypeRow'.static.Create(self, lb_Spare, 0.0, 0.0, 1.0, RowHeight * 0.88, Rows);
	TypeRow.OnMaskChanged = TypeRowChanged;
	TypeRow.OnFill = TypeRowFill;
	TypeRow.OnResize = TypeRowResize;
	// Everything moves down by the row. Labels, the search row and buttons keep their size (their text doesn't
	// get smaller); only what would now reach past the bottom, the lists and their frames, gets shorter.
	for (i = 0; i < Before.Length; i++)
	{
		Before[i].WinTop += RowHeight;
		if (Before[i].WinTop + Before[i].WinHeight > 0.999)
		{
			Before[i].WinHeight = 1.0 - Before[i].WinTop;
			BelowStretch[i] = 1;
		}
		Below[i] = Before[i];
		BelowTop[i] = Before[i].WinTop;
		BelowHeight[i] = Before[i].WinHeight;
	}
}

// The type row took more rows to fit its names (small screens): what's under it moves down by as much, and
// the lists get shorter. Works from the places EnableTypes gave them, so a bigger screen gets the room back.
function TypeRowResize(BC_WeaponTypeRow Sender, float Grew)
{
	local int i;

	TypeGrew += Grew;
	for (i = 0; i < Below.Length; i++)
	{
		Below[i].WinTop = BelowTop[i] + TypeGrew;
		Below[i].WinHeight = BelowHeight[i];
		if (Below[i].WinTop + Below[i].WinHeight > 1.0 || BelowStretch[i] != 0)
			Below[i].WinHeight = 1.0 - Below[i].WinTop;
	}
	if (Search != None)
		Search.Refit();		// the search rows grow again from their new places
	if (ChosenSearch != None)
		ChosenSearch.Refit();
}

// The search row grew to fit its text and pushed the spare list down: the chosen list starts level with it
function LevelLists()
{
	lb_Chosen.WinTop = lb_Spare.WinTop;
	lb_Chosen.WinHeight = lb_Spare.WinHeight;
}

function SetTypeMask(int Mask)
{
	if (TypeRow != None)
		TypeRow.SetMask(Mask);
}

function int GetTypeMask()
{
	if (TypeRow == None)
		return 0;
	return TypeRow.GetMask();
}

function TypeRowChanged(BC_WeaponTypeRow Sender, int Mask)
{
	OnTypesChanged(self, Mask);
}

function TypeRowFill(BC_WeaponTypeRow Sender)
{
	local int Added;

	Added = FillByType(Sender.GetMask());
	if (Added > 0)
		FillNote = Repl(AddedText, "%n", Added);
	else if (Full())
		FillNote = FullText;
	else
		FillNote = MatchesText;
	ShowCount();
}

// Adds every weapon of the catalogue of a type in Mask that isn't chosen, in the catalogue's order
// (an ordered list: each by its type, TypeOrder). Returns how many went in.
function int FillByType(int Mask)
{
	local array<string> Names;
	local int i, Added;

	for (i = 0; i < Catalogue.Length; i++)
		if (!Catalogue[i].bSection)
			Names[Names.Length] = Catalogue[i].ClassName;
	Added = class'BC_WeaponTypes'.static.Fill(Chosen, Names, Mask, bOrdered, TypeOrder, MaxChosen);
	if (Added > 0)
		Changed();
	return Added;
}

function SetOrdered(bool bNewOrdered, optional bool bNewNumbered)
{
	bOrdered = bNewOrdered;
	bNumbered = bNewNumbered;
	if (bOrdered)
	{
		b_Up.SetVisibility(true);
		b_Down.SetVisibility(true);
	}
	else
	{
		b_Up.SetVisibility(false);
		b_Down.SetVisibility(false);
	}
	Rebuild();
}

//=============================================================================
// Catalogue and choice
//=============================================================================
function ClearCatalogue()
{
	Catalogue.Length = 0;
}

function AddSection(string Heading)
{
	local int i;

	i = Catalogue.Length;
	Catalogue.Length = i + 1;
	Catalogue[i].Name = Heading;
	Catalogue[i].bSection = true;
}

function AddWeapon(string Name, string ClassName, optional Object Data)
{
	local int i;

	i = Catalogue.Length;
	Catalogue.Length = i + 1;
	Catalogue[i].Name = Name;
	Catalogue[i].ClassName = ClassName;
	Catalogue[i].Data = Data;
}

// Every weapon of the game, by name: Ballistic ones under their weapon types (Melee, Sidearms ... Misc),
// then UT2004, then the rest. A part given no heading is left out.
function AddAllGameWeapons(string BWHeading, string UTHeading, string OtherHeading)
{
	local array<CacheManager.WeaponRecord> Recs;
	local array<int> Kind;
	local int i, k, t;

	class'CacheManager'.static.GetWeaponList(Recs);
	class'BC_WeaponInfoCache'.static.SortWeaponRecords(Recs);

	// Kind: the weapon type of a Ballistic weapon (0-11), 100 UT2004, 101 the rest, -1 left out
	Kind.Length = Recs.Length;
	for (i = 0; i < Recs.Length; i++)
	{
		t = -1;
		if (class'BC_WeaponInfoCache'.static.IsValid(Recs[i].ClassName))
			t = class'BC_WeaponTypes'.static.TypeOf(Recs[i].ClassName);
		if (!class'BC_WeaponInfoCache'.static.IsValid(Recs[i].ClassName))
			Kind[i] = -1;
		else if (t != -1)
			Kind[i] = t;
		else if (Left(Recs[i].ClassName, 9) ~= "XWeapons." || Left(Recs[i].ClassName, 10) ~= "UTClassic." || Left(Recs[i].ClassName, 9) ~= "Onslaught")
			Kind[i] = 100;
		else
			Kind[i] = 101;
	}
	class'BC_WeaponInfoCache'.static.EndSession();

	ClearCatalogue();
	if (BWHeading != "")
		for (k = 0; k < 12; k++)
		{
			// the order of the weapon keys, 1 to 9 then 0, then Super and Misc
			t = (k + 1) % 10;
			if (k >= 10)
				t = k;
			AddSection(class'BC_WeaponTypes'.static.TypeName(t));
			for (i = 0; i < Recs.Length; i++)
				if (Kind[i] == t)
					AddWeapon(Recs[i].FriendlyName, Recs[i].ClassName);
		}
	for (k = 100; k < 102; k++)
	{
		if ((k == 100 && UTHeading == "") || (k == 101 && OtherHeading == ""))
			continue;
		if (k == 100)
			AddSection(UTHeading);
		else
			AddSection(OtherHeading);
		for (i = 0; i < Recs.Length; i++)
			if (Kind[i] == k)
				AddWeapon(Recs[i].FriendlyName, Recs[i].ClassName);
	}
}

function int FindInCatalogue(string ClassName)
{
	local int i;

	for (i = 0; i < Catalogue.Length; i++)
		if (!Catalogue[i].bSection && Catalogue[i].ClassName ~= ClassName)
			return i;
	return -1;
}

function int FindChosen(string ClassName)
{
	local int i;

	for (i = 0; i < Chosen.Length; i++)
		if (Chosen[i] ~= ClassName)
			return i;
	return -1;
}

function bool IsChosen(string ClassName)
{
	return FindChosen(ClassName) != -1;
}

// The chosen weapons, in order. A weapon the catalogue doesn't have stays chosen (another mod may be missing)
function SetChosen(array<string> Names)
{
	local int i;

	FillNote = "";
	Chosen.Length = 0;
	for (i = 0; i < Names.Length; i++)
		if (Names[i] != "" && !IsChosen(Names[i]))
			Chosen[Chosen.Length] = Names[i];
	Rebuild();
}

function GetChosen(out array<string> Names)
{
	Names = Chosen;
}

function string NameOf(string ClassName)
{
	local int i;
	local BC_WeaponInfoCache.WeaponInfo WI;

	i = FindInCatalogue(ClassName);
	if (i != -1)
		return Catalogue[i].Name;
	// Not in the catalogue. Either another mod's weapon while those are hidden, or one that's gone from the game
	if (!bHaveInstalled)
	{
		class'CacheManager'.static.GetWeaponList(Installed);
		bHaveInstalled = true;
	}
	for (i = 0; i < Installed.Length; i++)
		if (Installed[i].ClassName ~= ClassName)
			return Installed[i].FriendlyName;
	if (class'BC_WeaponInfoCache'.static.FindWeaponInfo(ClassName, WI) && WI.ItemName != "")
		return Repl(MissingText, "%s", WI.ItemName);
	return Repl(MissingText, "%s", Mid(ClassName, InStr(ClassName, ".") + 1));
}

//=============================================================================
// The two lists, made from the catalogue and the choice
//=============================================================================
function Rebuild()
{
	local int i, j, Sel, SpareTop, ChosenTop;
	local string SelSpare, SelChosen, Pending;
	local bool bPending;
	local array<int> Order;

	if (lb_Spare == None || bRebuilding)
		return;
	bRebuilding = true;

	SelSpare = lb_Spare.List.GetExtra();
	SelChosen = lb_Chosen.List.GetExtra();
	SpareTop = lb_Spare.List.Top;
	ChosenTop = lb_Chosen.List.Top;

	// spare: the catalogue less the chosen, a heading only over weapons left under it
	Search.Reset();
	lb_Spare.List.bNotify = false;
	lb_Spare.List.Clear();
	for (i = 0; i < Catalogue.Length; i++)
	{
		if (Catalogue[i].bSection)
		{
			Pending = Catalogue[i].Name;
			bPending = true;
			continue;
		}
		if (IsChosen(Catalogue[i].ClassName))
			continue;
		if (bPending)
		{
			lb_Spare.List.Add(Pending,,, true);
			bPending = false;
		}
		lb_Spare.List.Add(Catalogue[i].Name, Catalogue[i].Data, Catalogue[i].ClassName);
	}

	// chosen: in their order, or in the catalogue's
	ChosenSearch.Reset();
	lb_Chosen.List.bNotify = false;
	lb_Chosen.List.Clear();
	if (bOrdered)
	{
		for (i = 0; i < Chosen.Length; i++)
			Order[i] = i;
	}
	else
	{
		for (i = 0; i < Catalogue.Length; i++)
			if (!Catalogue[i].bSection)
			{
				j = FindChosen(Catalogue[i].ClassName);
				if (j != -1)
					Order[Order.Length] = j;
			}
		for (i = 0; i < Chosen.Length; i++)
			if (FindInCatalogue(Chosen[i]) == -1)
				Order[Order.Length] = i;
	}
	for (i = 0; i < Order.Length; i++)
	{
		j = Order[i];
		if (bNumbered)
			lb_Chosen.List.Add((i + 1) $ ". " $ NameOf(Chosen[j]),, Chosen[j]);
		else
			lb_Chosen.List.Add(NameOf(Chosen[j]),, Chosen[j]);
	}

	// the same weapons selected, the lists where they were
	Sel = lb_Spare.List.FindExtra(SelSpare);
	lb_Spare.List.Index = Sel;
	lb_Spare.List.Top = Clamp(SpareTop, 0, Max(0, lb_Spare.List.ItemCount - lb_Spare.List.ItemsPerPage));
	Sel = lb_Chosen.List.FindExtra(SelChosen);
	lb_Chosen.List.Index = Sel;
	lb_Chosen.List.Top = Clamp(ChosenTop, 0, Max(0, lb_Chosen.List.ItemCount - lb_Chosen.List.ItemsPerPage));
	lb_Spare.List.bNotify = true;
	lb_Chosen.List.bNotify = true;

	Search.Refresh();
	ChosenSearch.Refresh();

	ShowCount();
	bRebuilding = false;
	UpdateButtons();
}

function ShowCount()
{
	if (FillNote != "")
		l_Chosen.Caption = ChosenCaption @ "(" $ Chosen.Length $ "," @ FillNote $ ")";
	else
		l_Chosen.Caption = ChosenCaption @ "(" $ Chosen.Length $ ")";
}

// Nothing selected in either list (just opened, another slot): the first chosen weapon, or the first spare one,
// so the picture and boxes that go with the selected weapon aren't empty
function SelectFirst()
{
	if (lb_Spare.List.IsValid() || lb_Chosen.List.IsValid())
		return;
	if (lb_Chosen.List.ItemCount > 0)
		SelectRow(lb_Chosen.List, 0);
	else
		SelectRow(lb_Spare.List, 0);
}

function UpdateButtons()
{
	local int i;

	// Go by its place in the order since the search can hide the rows around it
	i = -1;
	if (lb_Chosen.List.IsValid())
		i = FindChosen(lb_Chosen.List.GetExtra());
	SetEnabled(b_Add, lb_Spare.List.IsValid() && !Full());
	SetEnabled(b_Remove, lb_Chosen.List.IsValid());
	SetEnabled(b_All, !Full());
	// while searching it only adds what the search shows
	if (Search != None && Search.Filter != "")
	{
		b_All.Caption = ShownCaption;
		b_All.SetHint(ShownHint);
	}
	else
	{
		b_All.Caption = AllCaption;
		b_All.SetHint(AllHint);
	}
	SetEnabled(b_None, Chosen.Length > 0);
	SetEnabled(b_Up, bOrdered && i > 0);
	SetEnabled(b_Down, bOrdered && i >= 0 && i < Chosen.Length - 1);
}

function SetEnabled(GUIComponent C, bool bEnable)
{
	if (bEnable)
		C.EnableMe();
	else
		C.DisableMe();
}

function bool Full()
{
	return MaxChosen > 0 && Chosen.Length >= MaxChosen;
}

//=============================================================================
// Changes
//=============================================================================
function AddWeapons(array<string> Names)
{
	local int i, At;

	At = Chosen.Length;
	if (bOrdered && lb_Chosen.List.IsValid())
		At = FindChosen(lb_Chosen.List.GetExtra()) + 1;

	for (i = 0; i < Names.Length; i++)
	{
		if (Names[i] == "" || IsChosen(Names[i]) || Full())
			continue;
		Chosen.Insert(At, 1);
		Chosen[At] = Names[i];
		At++;
	}
	Changed();
	if (bOrdered && Names.Length == 1)
		SelectChosen(Names[0]);
}

function RemoveWeapons(array<string> Names)
{
	local int i, j;

	for (i = 0; i < Names.Length; i++)
	{
		j = FindChosen(Names[i]);
		if (j != -1)
			Chosen.Remove(j, 1);
	}
	Changed();
}

function Changed()
{
	FillNote = "";
	Rebuild();
	OnChosenChanged(self);
}

function SelectChosen(string ClassName)
{
	local int i;

	i = lb_Chosen.List.FindExtra(ClassName);
	if (i != -1)
		lb_Chosen.List.SetIndex(i);
}

function AddSelected()
{
	local array<string> Names;
	local int i;

	if (!lb_Spare.List.IsValid())
		return;
	if (lb_Spare.List.IsSection())
	{
		AddHeading(lb_Spare.List.Index);
		return;
	}
	// the next spare weapon is selected after, for adding several in a row
	i = lb_Spare.List.Index;
	Names[0] = lb_Spare.List.GetExtra();
	AddWeapons(Names);
	SelectRow(lb_Spare.List, i);
}

// A heading of the spare list: every weapon under it (that the search shows) goes in
function AddHeading(int i)
{
	local array<string> Names;
	local int Before;

	for (i = i + 1; i < lb_Spare.List.ItemCount && !lb_Spare.List.Elements[i].bSection; i++)
		Names[Names.Length] = lb_Spare.List.Elements[i].ExtraStrData;
	Before = Chosen.Length;
	AddWeapons(Names);
	FillNote = Repl(AddedText, "%n", Chosen.Length - Before);
	ShowCount();
}

function RemoveSelected()
{
	local array<string> Names;
	local int i;

	if (!lb_Chosen.List.IsValid())
		return;
	i = lb_Chosen.List.Index;
	Names[0] = lb_Chosen.List.GetExtra();
	RemoveWeapons(Names);
	SelectRow(lb_Chosen.List, i);
}

// The row at this index, or the last one, skipping headings
function SelectRow(GUIList L, int i)
{
	i = Min(i, L.ItemCount - 1);
	while (i >= 0 && L.Elements[i].bSection)
		i++;
	if (i >= L.ItemCount)
		i = L.ItemCount - 1;
	if (i >= 0 && !L.Elements[i].bSection)
		L.SetIndex(i);
	UpdateButtons();
}

function AddAllShown()
{
	local array<string> Names;
	local int i;

	for (i = 0; i < lb_Spare.List.ItemCount; i++)
		if (!lb_Spare.List.Elements[i].bSection)
			Names[Names.Length] = lb_Spare.List.Elements[i].ExtraStrData;
	AddWeapons(Names);
}

function RemoveAll()
{
	Chosen.Length = 0;
	Changed();
}

function Move(int Dir)
{
	local int i;
	local string S;

	if (!bOrdered || !lb_Chosen.List.IsValid())
		return;
	S = lb_Chosen.List.GetExtra();
	i = FindChosen(S);
	if (i < 0 || i + Dir < 0 || i + Dir >= Chosen.Length)
		return;
	Chosen[i] = Chosen[i + Dir];
	Chosen[i + Dir] = S;
	Changed();
	SelectChosen(S);
}

// Dragged inside an ordered chosen list: the weapon goes to the row it was dropped on (past the end: last)
function MoveChosenTo(string S, int Row)
{
	local int i;

	i = FindChosen(S);
	if (!bOrdered || i < 0)
		return;
	if (Row < 0 || Row >= Chosen.Length)
		Row = Chosen.Length - 1;
	if (Row == i)
		return;
	Chosen.Remove(i, 1);
	Chosen.Insert(Row, 1);
	Chosen[Row] = S;
	Changed();
	SelectChosen(S);
}

//=============================================================================
// Input
//=============================================================================
function bool ButtonClick(GUIComponent Sender)
{
	if (Sender == b_Add)
		AddSelected();
	else if (Sender == b_Remove)
		RemoveSelected();
	else if (Sender == b_All)
		AddAllShown();
	else if (Sender == b_None)
	{
		if (Confirm == None)
			Confirm = new class'BC_ClickConfirm';
		if (Confirm.Check(b_None))
			RemoveAll();
	}
	else if (Sender == b_Up)
		Move(-1);
	else if (Sender == b_Down)
		Move(1);
	return true;
}

function bool ListDblClick(GUIComponent Sender)
{
	if (Sender == lb_Spare.List)
		AddSelected();
	else if (Sender == lb_Chosen.List)
		RemoveSelected();
	return true;
}

function ListChange(GUIComponent Sender)
{
	if (bRebuilding)
		return;
	UpdateButtons();
	if (GUIList(Sender) != None && GUIList(Sender).IsValid() && !GUIList(Sender).IsSection())
		OnWeaponSelected(self, GUIList(Sender).GetExtra());
}

// Enter or Right adds the selected spare weapon, Delete or Left takes the selected one out. The arrow keys
// step over headings.
function bool ListKeyEvent(out byte Key, out byte State, float delta)
{
	local GUIList L;
	local int Dir;

	if (Controller.FocusedControl == lb_Spare.List)
		L = lb_Spare.List;
	else
		L = lb_Chosen.List;

	if (L == lb_Spare.List && (Key == 0x0D || Key == 0x27))
	{
		if (State == 3)
			AddSelected();
		return true;
	}
	if (L == lb_Chosen.List && (Key == 0x2E || Key == 0x25))
	{
		if (State == 3)
			RemoveSelected();
		return true;
	}

	if (!L.InternalOnKeyEvent(Key, State, delta))
		return false;
	// Up and Page Up go back, the rest forward; at the end of the list the other way
	if (State == 1 && L.IsValid() && L.IsSection())
	{
		Dir = 1;
		if (Key == 0x26 || Key == 0x21 || Key == 0x24)
			Dir = -1;
		StepOverHeading(L, Dir);
	}
	return true;
}

function StepOverHeading(GUIList L, int Dir)
{
	local int i;

	i = L.Index;
	while (i >= 0 && i < L.ItemCount && L.Elements[i].bSection)
		i += Dir;
	if (i < 0 || i >= L.ItemCount)
	{
		i = L.Index;
		while (i >= 0 && i < L.ItemCount && L.Elements[i].bSection)
			i -= Dir;
	}
	if (i >= 0 && i < L.ItemCount)
		L.SetIndex(i);
}

// Dropped from one list on the other: added or taken out
function bool ListDragDrop(GUIComponent Sender)
{
	local array<GUIListElem> Dropped;
	local array<string> Names;
	local int i;

	if (Controller.DropTarget != Sender || GUIList(Controller.DropSource) == None)
		return false;
	if (Controller.DropSource == Sender)
	{
		// moved inside the chosen list (an ordered one)
		if (Sender != lb_Chosen.List || !bOrdered)
			return false;
		Dropped = lb_Chosen.List.GetPendingElements();
		if (Dropped.Length > 0)
			MoveChosenTo(Dropped[0].ExtraStrData, ChosenSearch.FullIndex(lb_Chosen.List.DropIndex));
		return true;
	}

	Dropped = GUIList(Controller.DropSource).GetPendingElements();
	for (i = 0; i < Dropped.Length; i++)
		if (!Dropped[i].bSection && Dropped[i].ExtraStrData != "")
			Names[Names.Length] = Dropped[i].ExtraStrData;

	if (Sender == lb_Chosen.List)
		AddWeapons(Names);
	else
		RemoveWeapons(Names);
	return true;
}

// The lists are made again after a drop: nothing to take out here
function ListEndDrag(GUIComponent Accepting, bool bAccepted)
{
	local GUIList L;

	L = GUIList(Controller.DropSource);
	if (L == None)
		return;
	L.bRepeatClick = Accepting == None;
	L.SetOutlineAlpha(255);
	L.ClearPendingElements();
}

defaultproperties
{
	ChosenCaption="Chosen"
	AllCaption="ALL >"
	AllHint="Choose every spare weapon."
	ShownCaption="ADD SHOWN >"
	ShownHint="Choose every spare weapon the search shows."
	AddedText="+%n added"
	MatchesText="nothing to add"
	FullText="full"
	MissingText="%s (missing)"
	PropagateVisibility=True

	Begin Object Class=GUIImage Name=SpareBox
		Image=Texture'2K4Menus.NewControls.Display99'
		ImageStyle=ISTY_Stretched
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.065000
		WinLeft=0.000000
		WinWidth=0.420000
		WinHeight=0.935000
		RenderWeight=0.002000
	End Object
	i_Spare=GUIImage'BCoreProV55.BC_WeaponListEditor.SpareBox'

	Begin Object Class=GUIImage Name=ChosenBox
		Image=Texture'2K4Menus.NewControls.Display99'
		ImageStyle=ISTY_Stretched
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.065000
		WinLeft=0.580000
		WinWidth=0.420000
		WinHeight=0.935000
		RenderWeight=0.002000
	End Object
	i_Chosen=GUIImage'BCoreProV55.BC_WeaponListEditor.ChosenBox'

	Begin Object Class=GUILabel Name=SpareLabel
		Caption="Spare Weapons"
		TextAlign=TXTA_Center
		TextColor=(B=255,G=255,R=255)
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.000000
		WinLeft=0.000000
		WinWidth=0.420000
		WinHeight=0.060000
	End Object
	l_Spare=GUILabel'BCoreProV55.BC_WeaponListEditor.SpareLabel'

	Begin Object Class=GUILabel Name=ChosenLabel
		TextAlign=TXTA_Center
		TextColor=(B=255,G=255,R=255)
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.000000
		WinLeft=0.580000
		WinWidth=0.420000
		WinHeight=0.060000
	End Object
	l_Chosen=GUILabel'BCoreProV55.BC_WeaponListEditor.ChosenLabel'

	Begin Object Class=GUIListBox Name=SpareList
		bVisibleWhenEmpty=True
		OnCreateComponent=SpareList.InternalOnCreateComponent
		IniOption="@Internal"
		Hint="Weapons not chosen. Double click, drag, Enter or ADD to choose one. On a heading they add all its weapons."
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.085000
		WinLeft=0.015000
		WinWidth=0.390000
		WinHeight=0.895000
		TabOrder=0
	End Object
	lb_Spare=GUIListBox'BCoreProV55.BC_WeaponListEditor.SpareList'

	Begin Object Class=GUIListBox Name=ChosenList
		bVisibleWhenEmpty=True
		OnCreateComponent=ChosenList.InternalOnCreateComponent
		IniOption="@Internal"
		Hint="The chosen weapons. Double click, drag, Delete or REMOVE to take one out."
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.085000
		WinLeft=0.595000
		WinWidth=0.390000
		WinHeight=0.895000
		TabOrder=1
	End Object
	lb_Chosen=GUIListBox'BCoreProV55.BC_WeaponListEditor.ChosenList'

	Begin Object Class=GUIButton Name=AddButton
		Caption="ADD >"
		Hint="Choose the selected spare weapon, or every weapon under the selected heading."
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.150000
		WinLeft=0.425000
		WinWidth=0.150000
		WinHeight=0.070000
		TabOrder=2
		OnClick=BC_WeaponListEditor.ButtonClick
		OnKeyEvent=AddButton.InternalOnKeyEvent
	End Object
	b_Add=GUIButton'BCoreProV55.BC_WeaponListEditor.AddButton'

	Begin Object Class=GUIButton Name=RemoveButton
		Caption="< REMOVE"
		Hint="Take the selected weapon out."
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.240000
		WinLeft=0.425000
		WinWidth=0.150000
		WinHeight=0.070000
		TabOrder=3
		OnClick=BC_WeaponListEditor.ButtonClick
		OnKeyEvent=RemoveButton.InternalOnKeyEvent
	End Object
	b_Remove=GUIButton'BCoreProV55.BC_WeaponListEditor.RemoveButton'

	Begin Object Class=GUIButton Name=AllButton
		Caption="ALL >"
		Hint="Choose every spare weapon."
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.380000
		WinLeft=0.425000
		WinWidth=0.150000
		WinHeight=0.070000
		TabOrder=4
		OnClick=BC_WeaponListEditor.ButtonClick
		OnKeyEvent=AllButton.InternalOnKeyEvent
	End Object
	b_All=GUIButton'BCoreProV55.BC_WeaponListEditor.AllButton'

	Begin Object Class=GUIButton Name=NoneButton
		Caption="< EMPTY"
		Hint="Empty the chosen list: every weapon goes back to the spare list. Takes two clicks."
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.470000
		WinLeft=0.425000
		WinWidth=0.150000
		WinHeight=0.070000
		TabOrder=5
		OnClick=BC_WeaponListEditor.ButtonClick
		OnKeyEvent=NoneButton.InternalOnKeyEvent
	End Object
	b_None=GUIButton'BCoreProV55.BC_WeaponListEditor.NoneButton'

	Begin Object Class=GUIButton Name=UpButton
		Caption="UP"
		Hint="Move the selected weapon one earlier."
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.610000
		WinLeft=0.425000
		WinWidth=0.150000
		WinHeight=0.070000
		TabOrder=6
		OnClick=BC_WeaponListEditor.ButtonClick
		OnKeyEvent=UpButton.InternalOnKeyEvent
	End Object
	b_Up=GUIButton'BCoreProV55.BC_WeaponListEditor.UpButton'

	Begin Object Class=GUIButton Name=DownButton
		Caption="DOWN"
		Hint="Move the selected weapon one later."
		bBoundToParent=True
		bScaleToParent=True
		WinTop=0.700000
		WinLeft=0.425000
		WinWidth=0.150000
		WinHeight=0.070000
		TabOrder=7
		OnClick=BC_WeaponListEditor.ButtonClick
		OnKeyEvent=DownButton.InternalOnKeyEvent
	End Object
	b_Down=GUIButton'BCoreProV55.BC_WeaponListEditor.DownButton'
}
