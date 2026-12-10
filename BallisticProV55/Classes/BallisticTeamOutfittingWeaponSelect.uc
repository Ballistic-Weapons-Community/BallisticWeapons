class BallisticTeamOutfittingWeaponSelect extends FloatingWindow;

var BC_TextFit			TextFit;		// keeps the text fitting at every resolution
var automated GUIListBox	    lb_Weapons;
var BC_ListSearch			Search;		// the search row over the weapon list
var automated GUIImage		    Box_WeapList, Box_Inventory, Pic_Weapon, Box_WeapIcon;
var automated GUIComboBox	 	cb_WeapLayoutIndex, cb_WeapCamoIndex;
var automated GUILabel   	    l_WeapTitle;
var automated GUILabel		l_Layout, l_Camo;	// the names beside the two boxes
var automated GUIScrollTextBox	tb_Desc;
var automated GUIButton         b_Cancel, b_OK;
var() float                     EdgeBorder[4];

var() array<byte> 					LayoutIndexList;
var() array<byte> 					CamoIndexList;
var bool							bScrollToPick;	// SelectCurrent ran before the list knew how many rows it shows
var() bool 							bUpdatingWeapon; //dont change layout unless we click the box

function AlignButtons()
{
	local float X,Y,Xs,Ys;
	local float WIP,HIP;

	WIP = ActualWidth();
	HIP = ActualHeight();

	Xs = b_Ok.ActualWidth() * 0.1;
	Ys = b_Ok.ActualHeight() * 0.1;

	X = 1 - ( (b_Ok.ActualWidth()  + Xs) / WIP) - (EdgeBorder[2] / WIP);
	Y = 1 - ( (b_Ok.ActualHeight() + Ys) / HIP) - (EdgeBorder[3] / HIP);

	b_Ok.WinLeft = X;
	b_Ok.WinTop = Y;

	X = 1 -( (b_Ok.ActualWidth() + b_Cancel.ActualWidth() + Xs) / WIP) - (EdgeBorder[2] / WIP);

	b_Cancel.WinLeft = X;
	b_Cancel.WinTop = Y;
}

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
    //Log("BallisticTeamOutfittingWeaponSelect::InitComponent");

	Super.InitComponent(MyController, MyOwner);

	TextFit = class'BC_TextFit'.static.Attach(self);
    AlignButtons();
    lb_Weapons.List.OnChange = InternalOnChange;
	lb_Weapons.List.OnDblClick = ListDblClick;
	lb_Weapons.List.OnRendered = ListRendered;
	Search = class'BC_ListSearch'.static.Create(self, lb_Weapons, lb_Weapons.List);
}

//======================================================================
// InitWeaponLists
//
// Sets up the weapon list with the dividers, then adds weapons in after 
// them by incrementing indices to get the new position.
//
// Azarael: Uses Cache instead of DynamicLoadObject on the entire list, 
// which caused severe load lag.
//======================================================================
function LoadWeapons(ClientTeamOutfittingInterface COI, int group)
{
	local int i, lastIndex;
	local BC_WeaponInfoCache.WeaponInfo WI;
	// hidden rows back first, or they come back after the new list
	if (Search != None)
		Search.ShowAll();
	
    //Log("BallisticTeamOutfittingWeaponSelect::LoadWeapons");

	lb_Weapons.List.Clear();

	lastIndex = -1;
	
	//Weapons here will be loaded explicitly if they're selected in the list, via the Extra string data.
	// The COI list is already sorted by inventory group.
	for (i=0; i < COI.GroupLength(group); i++)
	{
        if (LoadWIFromCache(COI.GetGroupItem(group, i), WI))
        {
            //Log("Group "$group$", index "$i$" is "$COI.GetGroupItem(group, i));

            if (WI.InventoryGroup != lastIndex)
            {
                lastIndex = WI.InventoryGroup;
                lb_Weapons.List.Add(class'BallisticWeaponClassInfo'.static.GetHeading(lastIndex),, "Weapon Category", true);
				LayoutIndexList.Insert(LayoutIndexList.Length, 1);
				CamoIndexList.Insert(CamoIndexList.Length, 1);
            }
            
            lb_Weapons.List.Add(WI.ItemName, , COI.GetGroupItem(group, i), false); // not a section
			LayoutIndexList.Insert(LayoutIndexList.Length, 1);
			CamoIndexList.Insert(CamoIndexList.Length, 1);
        }
	}

	if (Search != None)
		Search.Refresh();
    UpdateWeaponIconAndDesc();
}

// Get Name, BigIconMaterial and classname of weapon at index? in group?
simulated function bool LoadWIFromCache(string ClassStr, out BC_WeaponInfoCache.WeaponInfo WepInfo)
{
	local int i;

	WepInfo = class'BC_WeaponInfoCache'.static.AutoWeaponInfo(ClassStr, i);

	if (i==-1)
	{
		log("BallisticTeamOutfittingWeaponSelect::LoadWIFromCache: Error loading item: "$ClassStr, 'Warning');
		return false;
	}

	return true;
}

//give this function a gun, grab an array of layouts from cache, add each value to the combobox
// Azarael note: it's very unusual to pass a GUI component that is a member variable of a class to an instance function of that class
// leaving the signature as it is because I'm not sure of your future intent
function bool LoadLIFromBW(class<BallisticWeapon> BW)
{
	local int i;
		
	//clear old layouts
	cb_WeapLayoutIndex.Clear();
	
	if (BW.static.GetParams() == None)
	{
		log("Error loading item for outfitting: "$BW, 'Warning');
		return false;
	}
	
	for (i=0; i < BW.static.GetParams().default.Layouts.length; i++)
	{
		if (BW.static.GetParams().default.Layouts[i].LayoutName == "")
		{
			if (BW.static.GetParams().default.Layouts.length == 1)
				cb_WeapLayoutIndex.AddItem("Default");
			else
				cb_WeapLayoutIndex.AddItem("Layout: "$string(i));
		}
		else
			cb_WeapLayoutIndex.AddItem(BW.static.GetParams().default.Layouts[i].LayoutName);
	}
	
	return true;
}

//give this function a gun, grab an array of layouts from cache, add each value to the combobox

function bool LoadCIFromBW(class<BallisticWeapon> BW, int LayoutIndex)
{
	local int i;
	local array<int> AllowedCamos;
	//clear old layouts
	cb_WeapCamoIndex.Clear();
	
	if (LayoutIndex == -1) //layout box isn't even loaded yet
		return false;
		
	/*if (!bCamosInstalled)
	{
		cb_WeapCamoIndex.AddItem("Not Installed",, "0");
		return true;
	}*/
	

	// weapon has no parameters for this index
	if (BW.static.GetParams() == None)
	{
		log("Error loading item for outfitting: "$BW, 'Warning');
		return false;
	}

	AllowedCamos = BW.static.GetParams().default.Layouts[LayoutIndex].AllowedCamos;

	if (AllowedCamos.Length == 0 )
	{
		for (i=0; i < BW.static.GetParams().default.Camos.length; i++)
		{
			if (BW.static.GetParams().default.Camos[i].CamoName == "")
			{
				if (BW.static.GetParams().default.Camos.length == 1)
					cb_WeapCamoIndex.AddItem("None",, "0");
				else
					cb_WeapCamoIndex.AddItem("Camo "$string(i),, String(BW.static.GetParams().default.Camos[i].Index));
			}
			else
				cb_WeapCamoIndex.AddItem(BW.static.GetParams().default.Camos[i].CamoName,, String(BW.static.GetParams().default.Camos[i].Index));
		}
		cb_WeapCamoIndex.setIndex(CamoIndexList[FullRow()]);
	}
	else
	{
		for (i = 0; i < AllowedCamos.Length; i++)
		{
			cb_WeapCamoIndex.AddItem(BW.static.GetParams().default.Camos[AllowedCamos[i]].CamoName,, String(BW.static.GetParams().default.Camos[AllowedCamos[i]].Index));
			if (CamoIndexList[FullRow()] == BW.static.GetParams().default.Camos[AllowedCamos[i]].Index) //these damn boxes changing sizes
				cb_WeapCamoIndex.setIndex(i);
		}
	}
	
	if (cb_WeapCamoIndex.ItemCount() == 0)
		cb_WeapCamoIndex.AddItem("None",, "255");
	
	if (cb_WeapCamoIndex.ItemCount() > 1 && !class'BallisticReplicationInfo'.default.bNoRandomCamo)
	{
		cb_WeapCamoIndex.AddItem("Random",, "255");
		if (CamoIndexList[FullRow()] == 255) //these damn boxes changing sizes
			cb_WeapCamoIndex.setIndex(cb_WeapCamoIndex.ItemCount()-1);
	}
	
	return true;
}

//===========================================================================
// Update the boxes when the weapon list changes
//
// Azarael: Uses Cache.
//===========================================================================
function UpdateWeaponIconAndDesc()
{
	local class<BallisticWeapon> BW;
	
    l_WeapTitle.Caption = lb_Weapons.List.SelectedText();

    // nothing selected: a search that finds no weapon
    if (lb_Weapons.List.Index < 0)
    {
        tb_Desc.SetContent("");
        Pic_Weapon.Image = None;
        ShowPickers(false);
        return;
    }

    //Section header.
    if (lb_Weapons.List.IsSection())
    {
        tb_Desc.SetContent(class'BallisticWeaponClassInfo'.static.GetClassDescription(lb_Weapons.List.SelectedText()));
        Pic_Weapon.Image = None;
		ShowPickers(false);
        return;
    }

    //Check for items which have already been loaded.
    if (lb_Weapons.List.GetObject() != None)
    {
        if (class<BallisticWeapon>(lb_Weapons.List.GetObject()) != None)
        {
			bUpdatingWeapon=true;
			BW = class<BallisticWeapon>(lb_Weapons.List.GetObject());
            Pic_Weapon.Image = BW.default.BigIconMaterial;
            tb_Desc.SetContent(BW.static.GetShortManual());
			LoadLIFromBW(BW);
			cb_WeapLayoutIndex.setIndex(LayoutIndexList[FullRow()]);
			LoadCIFromBW(BW, LayoutIndexList[FullRow()]);
			ShowPickers(true);
			bUpdatingWeapon=false;
            return;
        }
        if (class<ConflictItem>(lb_Weapons.List.GetObject()) != None)
        {
            Pic_Weapon.Image = class<ConflictItem>(lb_Weapons.List.GetObject()).default.Icon;
            tb_Desc.SetContent(class<ConflictItem>(lb_Weapons.List.GetObject()).default.Description);
			ShowPickers(false);
            return;
        }
        return;
    }
    
    //Item not loaded. Load it and add it as the Object for the weapons list's current position.
    if (lb_Weapons.List.GetExtra() != "")
    {
        BW = class<BallisticWeapon>(DynamicLoadObject(lb_Weapons.List.GetExtra(), class'Class'));
        if (BW != None)
        {
			bUpdatingWeapon=true;
            Pic_Weapon.Image = BW.default.BigIconMaterial;
            tb_Desc.SetContent(BW.static.GetShortManual());
            lb_Weapons.List.SetObjectAtIndex(lb_Weapons.List.Index, BW);
			if (LayoutIndexList[FullRow()] == 0 && CamoIndexList[FullRow()] == 0) //check if initial load came with set layout
			{
				LoadLIFromBW(BW);
				LayoutIndexList[FullRow()] = cb_WeapLayoutIndex.getIndex();
				LoadCIFromBW(BW, cb_WeapLayoutIndex.getIndex());
			}
			else
			{
				LoadLIFromBW(BW);
				cb_WeapLayoutIndex.setIndex(LayoutIndexList[FullRow()]);
				LoadCIFromBW(BW, LayoutIndexList[FullRow()]);
			}
			CamoIndexList[FullRow()] = cb_WeapCamoIndex.getIndex();
			ShowPickers(true);
			bUpdatingWeapon=false;
        }
    }	
}

//===========================================================================
// InternalOnChange
//
// Dynamically load weapons we haven't yet selected.
//===========================================================================

// The layout and camo boxes with their names. A box with only one choice is greyed out
function ShowPickers(bool bShow)
{
	cb_WeapLayoutIndex.SetVisibility(bShow);
	cb_WeapCamoIndex.SetVisibility(bShow);
	l_Layout.SetVisibility(bShow);
	l_Camo.SetVisibility(bShow);
	if (bShow)
		GreyPickers();
}

function GreyPickers()
{
	if (cb_WeapLayoutIndex.ItemCount() > 1)
		cb_WeapLayoutIndex.EnableMe();
	else
		cb_WeapLayoutIndex.DisableMe();
	if (cb_WeapCamoIndex.ItemCount() > 1)
		cb_WeapCamoIndex.EnableMe();
	else
		cb_WeapCamoIndex.DisableMe();
}

// The selected weapon's place in the whole list, for the arrays kept beside it (the search hides rows)
function int FullRow()
{
	if (Search != None)
		return Search.FullIndex(lb_Weapons.List.Index);
	return lb_Weapons.List.Index;
}

function InternalOnChange(GUIComponent Sender)
{
	local class<BallisticWeapon> BW;
	
	if (Sender==lb_Weapons.List)
	{
        UpdateWeaponIconAndDesc();
	}	
	else if (Sender == cb_WeapLayoutIndex )
	{
		if (lb_Weapons.List.GetObject() != None && class<BallisticWeapon>(lb_Weapons.List.GetObject()) != None && !bUpdatingWeapon)
		{
			LayoutIndexList[FullRow()] = cb_WeapLayoutIndex.getIndex();
			if (class<BallisticWeapon>(lb_Weapons.List.GetObject()) != None)
			{
				BW = class<BallisticWeapon>(lb_Weapons.List.GetObject());
				LoadCIFromBW(BW, LayoutIndexList[FullRow()]);
				GreyPickers();
			}
		}
	}	
	else if (Sender == cb_WeapCamoIndex )
	{
		if (lb_Weapons.List.GetObject() != None && class<BallisticWeapon>(lb_Weapons.List.GetObject()) != None && !bUpdatingWeapon)
		{
			CamoIndexList[FullRow()] = byte(cb_WeapCamoIndex.getExtra());
		}
	}
}

function bool InternalOnClick(GUIComponent Sender)
{
    if ( Sender == b_OK )
	{
		Controller.CloseMenu(false);
		return true;
	}

	if ( Sender == b_Cancel )
	{
		Controller.CloseMenu(true);
		return true;
	}
	return false;
}

// Opens on the weapon the slot has now, with its layout and camo ("Class|Layout|Camo", like GetDataString)
function SelectCurrent(string Data)
{
	local array<string> Parts;
	local int i, Full;

	if (Data == "")
		return;
	Split(Data, "|", Parts);
	for (i = 0; i < lb_Weapons.List.ItemCount; i++)
	{
		if (lb_Weapons.List.Elements[i].bSection || !(lb_Weapons.List.Elements[i].ExtraStrData ~= Parts[0]))
			continue;
		Full = i;
		if (Search != None)
			Full = Search.FullIndex(i);
		if (Parts.Length > 2)
		{
			LayoutIndexList[Full] = int(Parts[1]);
			CamoIndexList[Full] = int(Parts[2]);
		}
		lb_Weapons.List.SetIndex(i);
		bScrollToPick = true;
		return;
	}
}

// The list has no row count until it's drawn once, so the scroll to the slot's weapon waits for that
function ListRendered(Canvas C)
{
	if (!bScrollToPick || lb_Weapons.List.ItemsPerPage <= 0)
		return;
	bScrollToPick = false;
	lb_Weapons.List.SetTopItem(lb_Weapons.List.Index - lb_Weapons.List.ItemsPerPage / 2);
}

// Double click or Enter on a weapon picks it, Esc closes without picking
function bool ListDblClick(GUIComponent Sender)
{
	if (GetDataString() != "")
		return InternalOnClick(b_OK);
	return true;
}

function bool InternalOnKeyEvent(out byte Key, out byte State, float delta)
{
	if (Key == 0x0D && State == 3 && GetDataString() != "")
		return InternalOnClick(b_OK);
	if (Key == 0x1B && State == 3)
		return InternalOnClick(b_Cancel);
	return false;
}

function string GetDataString()
{
	local String ls;
	// A heading is no weapon. The list starts out on one.
	if(lb_Weapons.List.Index == -1 || lb_Weapons.List.IsSection())
		return "";
	ls = lb_Weapons.List.GetExtra() $ "|" $ LayoutIndexList[FullRow()] $ "|" $ CamoIndexList[FullRow()]; //ew
	return ls;
}

defaultproperties
{
	InactiveFadeColor=(R=60,G=60,B=60,A=255)
	bResizeWidthAllowed=False
	bResizeHeightAllowed=False
	bAllowedAsLast=false
	bCaptureInput=True

	DefaultLeft=0.125
	DefaultTop=0.15
	DefaultWidth=0.74
	DefaultHeight=0.7

	WinLeft=0.125
	WinTop=0.15
	WinWidth=0.74
	WinHeight=0.7

    WindowName="Select Weapon"
	OnKeyEvent=InternalOnKeyEvent

    EdgeBorder(0)=16
    EdgeBorder(1)=24
    EdgeBorder(2)=16
    EdgeBorder(3)=24

	Begin Object Class=GUIButton Name=LockedCancelButton
        bBoundToParent=true
		WinWidth=0.16
		WinLeft=0.51
		WinTop=0.85
        Caption="Cancel"
        TabOrder=99
        OnClick=InternalOnClick
        bAutoShrink=False
    End Object
    b_Cancel=LockedCancelButton

	Begin Object Class=GUIButton Name=LockedOKButton
        bBoundToParent=true
		WinWidth=0.16
		WinLeft=0.743
		WinTop=0.85
        Caption="OK"
        OnClick=InternalOnClick
        TabOrder=100
        bAutoShrink=False
    End Object
    b_OK=LockedOKButton

    Begin Object Class=GUIListBox Name=lb_WeaponsList
        bBoundToParent=true
         bVisibleWhenEmpty=True
         OnCreateComponent=lb_WeaponsList.InternalOnCreateComponent
         IniOption="@Internal"
         Hint="Available items. Double click one or press Enter to pick it."
         WinTop=0.095000
         WinLeft=0.0150000
         WinWidth=0.400000
         WinHeight=0.750000
         RenderWeight=0.520000
         TabOrder=1
     End Object
     lb_Weapons=GUIListBox'lb_WeaponsList'

     Begin Object Class=GUIImage Name=Box_WeapListImg
        bBoundToParent=true
         Image=Texture'2K4Menus.NewControls.Display99'
         ImageStyle=ISTY_Stretched
         WinTop=0.05000
         WinWidth=0.430000
         WinHeight=0.8500
         RenderWeight=0.002000
     End Object
     Box_WeapList=GUIImage'Box_WeapListImg'

     Begin Object Class=GUIImage Name=Pic_WeaponImg
        bBoundToParent=true
         //Image=Texture'2K4Menus.NewControls.Display99'
         ImageStyle=ISTY_Justified
         ImageAlign=IMGA_Center
         WinTop=0.095
         WinLeft=0.515000
         WinWidth=0.40000
         WinHeight=0.226000
         RenderWeight=0.004000
     End Object
     Pic_Weapon=GUIImage'Pic_WeaponImg'

     Begin Object Class=GUIImage Name=Box_WeapIconImg
        bBoundToParent=true
         Image=Texture'2K4Menus.NewControls.Display99'
         ImageStyle=ISTY_Stretched
         WinTop=0.050000
         WinLeft=0.450000
         WinWidth=0.540000
         WinHeight=0.85000
         RenderWeight=0.002000
     End Object
     Box_WeapIcon=GUIImage'Box_WeapIconImg'

     Begin Object Class=GUILabel Name=l_WeapTitlelabel
        bBoundToParent=true
         TextAlign=TXTA_Center
         TextColor=(B=255,G=255,R=255)
         WinTop=0.0464
         WinLeft=0.51000
         WinWidth=0.430000
         WinHeight=0.050000
     End Object
     l_WeapTitle=GUILabel'l_WeapTitlelabel'

     Begin Object Class=GUIScrollTextBox Name=WeaponDescription
        bBoundToParent=true
         CharDelay=0.001500
         EOLDelay=0.250000
         bVisibleWhenEmpty=True
         OnCreateComponent=WeaponDescription.InternalOnCreateComponent
         FontScale=FNS_Small
         WinTop=0.330000
         WinLeft=0.480000
         WinWidth=0.500000
         WinHeight=0.50000
         RenderWeight=0.510000
         TabOrder=0
         bAcceptsInput=False
         bNeverFocus=True
     End Object
     tb_Desc=GUIScrollTextBox'WeaponDescription'
	 
     Begin Object Class=GUIComboBox Name=cb_WeapLayoutIndexComBox
        bBoundToParent=true
         MaxVisibleItems=16
         Hint="Weapon layouts."
         WinTop=0.280000
         WinLeft=0.540000
         WinWidth=0.170000
         WinHeight=0.040000
         TabOrder=0
         OnChange=BallisticTeamOutfittingWeaponSelect.InternalOnChange
         OnKeyEvent=cb_WeapLayoutIndexComBox.InternalOnKeyEvent
     End Object
     cb_WeapLayoutIndex=GUIComboBox'cb_WeapLayoutIndexComBox'
	 
     Begin Object Class=GUIComboBox Name=cb_WeapCamoIndexComBox
        bBoundToParent=true
         MaxVisibleItems=16
         Hint="Weapon camos."
         WinTop=0.280000
         WinLeft=0.790000
         WinWidth=0.170000
         WinHeight=0.040000
         TabOrder=0
         OnChange=BallisticTeamOutfittingWeaponSelect.InternalOnChange
         OnKeyEvent=cb_WeapCamoIndexComBox.InternalOnKeyEvent
     End Object
     cb_WeapCamoIndex=GUIComboBox'cb_WeapCamoIndexComBox'

     Begin Object Class=GUILabel Name=LayoutLabel
        bBoundToParent=true
         Caption="Layout"
         TextAlign=TXTA_Right
         TextColor=(B=255,G=255,R=255)
         TextFont="UT2SmallFont"
         WinTop=0.280000
         WinLeft=0.450000
         WinWidth=0.085000
         WinHeight=0.040000
     End Object
     l_Layout=GUILabel'LayoutLabel'

     Begin Object Class=GUILabel Name=CamoLabel
        bBoundToParent=true
         Caption="Camo"
         TextAlign=TXTA_Right
         TextColor=(B=255,G=255,R=255)
         TextFont="UT2SmallFont"
         WinTop=0.280000
         WinLeft=0.715000
         WinWidth=0.070000
         WinHeight=0.040000
     End Object
     l_Camo=GUILabel'CamoLabel'
}
