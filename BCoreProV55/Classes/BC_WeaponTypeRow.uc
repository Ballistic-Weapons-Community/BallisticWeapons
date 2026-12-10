//=============================================================================
// BC_WeaponTypeRow
//
// The row of weapon type check boxes over a weapon list (Grenades, Melee,
// Sidearms ... Super, Misc: BC_WeaponTypes) and its FILL BY TYPE button.
// The boxes say which types the list or slot shown takes; FILL BY TYPE adds
// the guns of those types the list doesn't have. OnMaskChanged tells the
// owner the boxes changed, OnFill that the button was pressed.
//
// Folded (how it starts, BC_MenuMemory keeps the choice) it is one line that
// names the ticked types, with EDIT TYPES to open it and FILL BY TYPE; open,
// HIDE under the caption folds it again. The lists get the room it gives up.
//
// Create() places it like another component (inside a tab: relative to it).
//=============================================================================
class BC_WeaponTypeRow extends GUI;

var array<BC_TypeCheckBox>	Boxes;
var GUILabel			Caption, Summary;
var GUIButton			FillButton, FoldButton;
var bool				bSetting;
var bool				bFolded;						// one line naming the ticked types, no boxes
var GUIComponent		PlacedLike;							// placed the way this is (inside a tab: relative to it)
var float				MadeX, MadeY, MadeW, MadeH;		// where Create put the row
var int					MadeRows;
var float				ShownH;							// its height now: more than MadeH when it took more rows
var int					LaidSig;

var localized string	TakesCaption, FillCaption, FillHint;
var localized string	EditCaption, EditHint, HideCaption, HideHint, AllTypesText, NoTypesText, SomeTypesText;

delegate OnMaskChanged(BC_WeaponTypeRow Sender, int Mask);
delegate OnFill(BC_WeaponTypeRow Sender);
delegate OnResize(BC_WeaponTypeRow Sender, float Grew);	// the row got Grew taller (or shorter, below 0)

// Rows: how many rows the twelve boxes take (1 or 2; more when their names don't fit)
static function BC_WeaponTypeRow Create(GUIMultiComponent Owner, GUIComponent PlaceLike, float X, float Y, float W, float H, optional int Rows)
{
	local BC_WeaponTypeRow R;

	if (Owner == None)
		return None;
	R = new class'BC_WeaponTypeRow';
	R.Init(Owner, PlaceLike, X, Y, W, H, Rows);
	return R;
}

function Init(GUIMultiComponent Owner, GUIComponent PlaceLike, float X, float Y, float W, float H, int Rows)
{
	local int i;
	local BC_TypeCheckBox B;

	if (Rows < 1)
		Rows = 1;
	PlacedLike = PlaceLike;
	MadeX = X;
	MadeY = Y;
	MadeW = W;
	MadeH = H;
	MadeRows = Rows;

	Caption = GUILabel(Owner.AddComponent("XInterface.GUILabel"));
	Caption.Caption = TakesCaption;
	Caption.TextColor = class'Canvas'.static.MakeColor(255, 255, 255, 255);
	Caption.TextFont = "UT2SmallFont";	// a label without a style ignores FontScale
	Caption.OnPreDraw = FitRows;

	Summary = GUILabel(Owner.AddComponent("XInterface.GUILabel"));
	Summary.TextColor = class'Canvas'.static.MakeColor(255, 210, 0, 255);
	Summary.TextFont = "UT2SmallFont";

	for (i = 0; i < class'BC_WeaponTypes'.static.NumTypes(); i++)
	{
		B = new(None) class'BC_TypeCheckBox';
		B.Caption = class'BC_WeaponTypes'.default.TypeNames[i];
		B.Hint = class'BC_WeaponTypes'.default.TypeHints[i];
		B.bFlipped = true;
		B.CaptionWidth = 0.9;
		B.FontScale = FNS_Small;
		B.IniOption = "@Internal";
		Owner.AppendComponent(B);
		B.MyLabel.FontScale = FNS_Small;
		B.MyLabel.TextAlign = TXTA_Left;	// next to its own box, not against the next one
		B.OnChange = BoxChanged;
		Boxes[i] = B;
	}

	FillButton = GUIButton(Owner.AddComponent("XInterface.GUIButton"));
	FillButton.Caption = FillCaption;
	FillButton.Hint = FillHint;
	FillButton.FontScale = FNS_Small;
	FillButton.bWrapCaption = true;
	FillButton.OnClick = FillClicked;

	FoldButton = GUIButton(Owner.AddComponent("XInterface.GUIButton"));
	FoldButton.FontScale = FNS_Small;
	FoldButton.OnClick = FoldClicked;

	bFolded = !class'BC_MenuMemory'.default.bTypeRowOpen;
	ShowFold();
	Layout(Rows, H, W * 0.08, W * 0.09);
	ShownH = H;
}

// Places everything: the boxes in Rows rows of height H in all, the caption LabelW wide on the left and
// FILL BY TYPE ButtonW wide on the right (its caption wraps onto two lines). HIDE goes under the caption
function Layout(int Rows, float H, float LabelW, float ButtonW)
{
	local int i, Pos, PerRow;
	local float BoxW, RowH;

	PerRow = (Boxes.Length + Rows - 1) / Rows;
	RowH = H / Rows;
	BoxW = (MadeW - LabelW - ButtonW - MadeW * 0.01) / PerRow;
	Place(Caption, PlacedLike, MadeX, MadeY, LabelW, FMin(RowH, MadeH / MadeRows));
	for (i = 0; i < Boxes.Length; i++)
	{
		Pos = ShownAt(i);
		Place(Boxes[i], PlacedLike, MadeX + LabelW + BoxW * (Pos % PerRow), MadeY + RowH * (Pos / PerRow), BoxW * 0.97, RowH * 0.9);
	}
	Place(FillButton, PlacedLike, MadeX + MadeW - ButtonW, MadeY, ButtonW, FMin(H, MadeH) * 0.9);
	Place(FoldButton, PlacedLike, MadeX, MadeY + RowH, LabelW * 0.95, RowH * 0.9);
}

// The folded row is the caption, the ticked types, EDIT TYPES and FILL BY TYPE on one line of height H
function LayoutFolded(float H, float LabelW, float EditW, float FillW)
{
	local float Gap;

	Gap = MadeW * 0.01;
	Place(Caption, PlacedLike, MadeX, MadeY, LabelW, H);
	Place(Summary, PlacedLike, MadeX + LabelW, MadeY, MadeW - LabelW - EditW - FillW - Gap * 2, H);
	Place(FoldButton, PlacedLike, MadeX + MadeW - FillW - Gap - EditW, MadeY, EditW, H * 0.9);
	Place(FillButton, PlacedLike, MadeX + MadeW - FillW, MadeY, FillW, H * 0.9);
}

// Drawn before the caption: when the type names don't fit beside their boxes (small screens), the boxes go
// onto more rows and the row grows to hold them. OnResize tells the owner how much taller it got
function bool FitRows(Canvas C)
{
	local int i, Rows, PerRow, Sig;
	local float XL, YL, Widest, TextH, PxW, PxH, LabelW, ButtonW, EditW, Room, NewH;
	local GUIFont GF;

	if (Boxes.Length == 0 || Boxes[0].MyLabel == None || Boxes[0].MyLabel.Style == None || FillButton.Style == None || FoldButton.Style == None)
		return false;
	Sig = C.SizeX * 31 + C.SizeY * 7 + int(Boxes[0].MyLabel.FontScale) + int(FillButton.FontScale) * 3;
	if (Sig == LaidSig || Caption.WinWidth <= 0 || Caption.WinHeight <= 0 || Caption.ActualWidth() <= 0)
		return false;
	LaidSig = Sig;
	PxW = Caption.ActualWidth() / Caption.WinWidth;		// pixels per unit of the owner's width
	PxH = Caption.ActualHeight() / Caption.WinHeight;

	for (i = 0; i < Boxes.Length; i++)
	{
		Boxes[i].MyLabel.Style.TextSize(C, Boxes[i].MyLabel.MenuState, Boxes[i].Caption, XL, YL, Boxes[i].MyLabel.FontScale);
		Widest = FMax(Widest, XL);
		TextH = FMax(TextH, YL);
	}

	LabelW = MadeW * 0.08;
	GF = Caption.Controller.GetMenuFont(Caption.TextFont);
	if (GF != None && GF.GetFont(C.SizeX) != None)
	{
		C.Font = GF.GetFont(C.SizeX);
		C.TextSize(TakesCaption, XL, YL);
		LabelW = FMax(LabelW, (XL + 4) / PxW);
	}

	if (bFolded)
	{
		FillButton.Style.TextSize(C, FillButton.MenuState, FillCaption, XL, YL, FillButton.FontScale);
		ButtonW = (XL + 14) / PxW;
		FoldButton.Style.TextSize(C, FoldButton.MenuState, EditCaption, XL, YL, FoldButton.FontScale);
		EditW = (XL + 14) / PxW;
		NewH = FMax(MadeH / MadeRows, TextH * 1.3 / PxH);
		LayoutFolded(NewH, LabelW, EditW, ButtonW);
		// the ticked types by name, or how many there are when the names don't fit
		Summary.Caption = TypeList();
		if (GF != None && GF.GetFont(C.SizeX) != None)
		{
			C.TextSize(Summary.Caption, XL, YL);
			if (XL > Summary.WinWidth * PxW)
				Summary.Caption = Repl(SomeTypesText, "%n", Ticked());
		}
	}
	else
	{
		FillButton.Style.TextSize(C, FillButton.MenuState, FillCaption, XL, YL, FillButton.FontScale);
		ButtonW = FMax(MadeW * 0.09, (XL * 0.6 + 10) / PxW);	// wrapped onto two lines
		FoldButton.Style.TextSize(C, FoldButton.MenuState, HideCaption, XL, YL, FoldButton.FontScale);
		LabelW = FMax(LabelW, (XL + 12) / PxW);

		// fewest rows (from the asked number up to 4) where the longest name fits beside its box
		for (Rows = Max(MadeRows, 2); Rows < 4; Rows++)
		{
			PerRow = (Boxes.Length + Rows - 1) / Rows;
			// the column, less the square box (as tall as its row) and the gap after it
			NewH = FMax(MadeH, Rows * TextH * 1.15 / PxH);
			Room = (MadeW - LabelW - ButtonW - MadeW * 0.01) / PerRow * 0.97 * PxW - NewH / Rows * 0.9 * PxH * (1 + Boxes[0].GapScale);
			if (Widest + 4 <= Room)
				break;
		}
		NewH = FMax(MadeH, Rows * TextH * 1.15 / PxH);
		Layout(Rows, NewH, LabelW, ButtonW);
	}
	if (NewH != ShownH)
	{
		OnResize(self, NewH - ShownH);
		ShownH = NewH;
	}
	return true;
}

// The ticked types' names in the order the boxes show them
function string TypeList()
{
	local int i, Pos, n;
	local string S;

	n = Ticked();
	if (n == Boxes.Length)
		return AllTypesText;
	if (n == 0)
		return NoTypesText;
	for (Pos = 0; Pos < Boxes.Length; Pos++)
		for (i = 0; i < Boxes.Length; i++)
			if (ShownAt(i) == Pos && Boxes[i].IsChecked())
			{
				if (S != "")
					S = S $ ", ";
				S = S $ Boxes[i].Caption;
			}
	return S;
}

function int Ticked()
{
	local int i, n;

	for (i = 0; i < Boxes.Length; i++)
		if (Boxes[i].IsChecked())
			n++;
	return n;
}

// Where a type's box sits: in weapon key order (1 to 9, then 0), then Super and Misc, the way the spare list's
// sections run
static function int ShownAt(int Type)
{
	if (Type == 0)
		return 9;
	if (Type <= 9)
		return Type - 1;
	return Type;
}

function Place(GUIComponent C, GUIComponent Like, float X, float Y, float W, float H)
{
	if (Like != None)
	{
		C.bBoundToParent = Like.bBoundToParent;
		C.bScaleToParent = Like.bScaleToParent;
	}
	C.WinLeft = X;
	C.WinTop = Y;
	C.WinWidth = W;
	C.WinHeight = H;
	C.RenderWeight = 0.6;
}

function SetWidth(float W)
{
	MadeW = W;
	LaidSig = 0;
}

function SetMask(int Mask)
{
	local int i;

	bSetting = true;
	for (i = 0; i < Boxes.Length; i++)
		Boxes[i].Checked(class'BC_WeaponTypes'.static.MaskHas(Mask, i));
	bSetting = false;
	LaidSig = 0;	// the folded line names them
}

function int GetMask()
{
	local int i, Mask;

	for (i = 0; i < Boxes.Length; i++)
		if (Boxes[i].IsChecked())
			Mask = Mask | (1 << i);
	return Mask;
}

function SetEnabled(bool bEnable)
{
	local int i;

	for (i = 0; i < Boxes.Length; i++)
	{
		if (bEnable)
			Boxes[i].EnableMe();
		else
			Boxes[i].DisableMe();
	}
	if (bEnable)
		FillButton.EnableMe();
	else
		FillButton.DisableMe();
}

function SetVisibility(bool bVisible)
{
	local int i;

	for (i = 0; i < Boxes.Length; i++)
		Boxes[i].SetVisibility(bVisible);
	Caption.SetVisibility(bVisible);
	FillButton.SetVisibility(bVisible);
	FoldButton.SetVisibility(bVisible);
	Summary.SetVisibility(bVisible);
	if (bVisible)
		ShowFold();
}

// Showing the owner shows every box. A folded row hides them again
function ShowFold()
{
	local int i;

	for (i = 0; i < Boxes.Length; i++)
		Boxes[i].SetVisibility(!bFolded);
	Summary.SetVisibility(bFolded);
	FillButton.bWrapCaption = !bFolded;
	if (bFolded)
	{
		FoldButton.Caption = EditCaption;
		FoldButton.SetHint(EditHint);
	}
	else
	{
		FoldButton.Caption = HideCaption;
		FoldButton.SetHint(HideHint);
	}
}

function BoxChanged(GUIComponent Sender)
{
	if (bSetting)
		return;
	OnMaskChanged(self, GetMask());
}

function bool FillClicked(GUIComponent Sender)
{
	OnFill(self);
	return true;
}

function bool FoldClicked(GUIComponent Sender)
{
	bFolded = !bFolded;
	class'BC_MenuMemory'.static.SetTypeRowOpen(!bFolded);
	ShowFold();
	LaidSig = 0;
	return true;
}

defaultproperties
{
	TakesCaption="Auto-fill:"
	FillCaption="FILL BY TYPE"
	FillHint="Add every weapon of the ticked types this list doesn't have yet. Weapons already in it stay. A weapon's type is its weapon key, or Super for heavy weapons."
	EditCaption="EDIT TYPES"
	EditHint="Show the type boxes, to change which weapon types FILL BY TYPE adds."
	HideCaption="HIDE"
	HideHint="Hide the type boxes. The row then just names the ticked types, and the lists get more room."
	AllTypesText="every type"
	NoTypesText="no types ticked"
	SomeTypesText="%n types ticked"
}
