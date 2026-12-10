//=============================================================================
// BC_WeaponTypeRow
//
// The row of weapon type check boxes over a weapon list (Grenades, Melee,
// Sidearms ... Super, Misc: BC_WeaponTypes) and its FILL BY TYPE button.
// The boxes say which types the list or slot shown takes; FILL BY TYPE adds
// the guns of those types the list doesn't have. OnMaskChanged tells the
// owner the boxes changed, OnFill that the button was pressed.
//
// Create() places it like another component (inside a tab: relative to it).
//=============================================================================
class BC_WeaponTypeRow extends GUI;

var array<BC_TypeCheckBox>	Boxes;
var GUILabel			Caption;
var GUIButton			FillButton;
var bool				bSetting;
var GUIComponent		PlacedLike;							// placed the way this is (inside a tab: relative to it)
var float				MadeX, MadeY, MadeW, MadeH;		// where Create put the row
var int					MadeRows;
var float				ShownH;							// its height now: more than MadeH when it took more rows
var int					LaidSig;

var localized string	TakesCaption, FillCaption, FillHint;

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

	Layout(Rows, H, W * 0.08, W * 0.09);
	ShownH = H;
}

// Places everything: the boxes in Rows rows of height H in all, the caption LabelW wide on the left and
// FILL BY TYPE ButtonW wide on the right (its caption wraps onto two lines)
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
}

// Drawn before the caption: when the type names don't fit beside their boxes (small screens), the boxes go
// onto more rows and the row grows to hold them. OnResize tells the owner how much taller it got
function bool FitRows(Canvas C)
{
	local int i, Rows, PerRow, Sig;
	local float XL, YL, Widest, TextH, PxW, PxH, LabelW, ButtonW, Room, NewH;
	local GUIFont GF;

	if (Boxes.Length == 0 || Boxes[0].MyLabel == None || Boxes[0].MyLabel.Style == None || FillButton.Style == None)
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
	FillButton.Style.TextSize(C, FillButton.MenuState, FillCaption, XL, YL, FillButton.FontScale);
	ButtonW = FMax(MadeW * 0.09, (XL * 0.6 + 10) / PxW);	// wrapped onto two lines

	// fewest rows (from the asked number up to 4) where the longest name fits beside its box
	for (Rows = MadeRows; Rows < 4; Rows++)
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
	if (NewH != ShownH)
	{
		OnResize(self, NewH - ShownH);
		ShownH = NewH;
	}
	return true;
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

function SetMask(int Mask)
{
	local int i;

	bSetting = true;
	for (i = 0; i < Boxes.Length; i++)
		Boxes[i].Checked(class'BC_WeaponTypes'.static.MaskHas(Mask, i));
	bSetting = false;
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

defaultproperties
{
	TakesCaption="Auto-fill:"
	FillCaption="FILL BY TYPE"
	FillHint="Add every weapon of the ticked types this list doesn't have yet. Weapons already in it stay. A weapon's type is its weapon key, or Super for heavy weapons."
}
