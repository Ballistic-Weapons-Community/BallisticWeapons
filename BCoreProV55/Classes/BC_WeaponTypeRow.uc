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

var array<moCheckBox>	Boxes;
var GUILabel			Caption;
var GUIButton			FillButton;
var bool				bSetting;

var localized string	TakesCaption, FillCaption, FillHint;

delegate OnMaskChanged(BC_WeaponTypeRow Sender, int Mask);
delegate OnFill(BC_WeaponTypeRow Sender);

// Rows: how many rows the twelve boxes take (1 or 2)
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
	local int i, Pos, PerRow;
	local float LabelW, ButtonW, BoxW, RowH;
	local moCheckBox B;

	if (Rows < 1)
		Rows = 1;
	PerRow = (class'BC_WeaponTypes'.static.NumTypes() + Rows - 1) / Rows;
	RowH = H / Rows;
	LabelW = W * 0.08;
	ButtonW = W * 0.15;
	BoxW = (W - LabelW - ButtonW - W * 0.01) / PerRow;

	Caption = GUILabel(Owner.AddComponent("XInterface.GUILabel"));
	Caption.Caption = TakesCaption;
	Caption.TextColor = class'Canvas'.static.MakeColor(255, 255, 255, 255);
	Caption.FontScale = FNS_Small;
	Place(Caption, PlaceLike, X, Y, LabelW, RowH);

	for (i = 0; i < class'BC_WeaponTypes'.static.NumTypes(); i++)
	{
		B = new(None) class'moCheckBox';
		B.Caption = class'BC_WeaponTypes'.default.TypeNames[i];
		B.Hint = class'BC_WeaponTypes'.default.TypeHints[i];
		B.bFlipped = true;
		B.CaptionWidth = 0.78;
		B.FontScale = FNS_Small;
		B.IniOption = "@Internal";
		Owner.AppendComponent(B);
		B.MyLabel.FontScale = FNS_Small;
		B.MyLabel.TextAlign = TXTA_Left;	// next to its own box, not against the next one
		B.OnChange = BoxChanged;
		Pos = ShownAt(i);
		Place(B, PlaceLike, X + LabelW + BoxW * (Pos % PerRow), Y + RowH * (Pos / PerRow), BoxW * 0.97, RowH * 0.9);
		Boxes[i] = B;
	}

	FillButton = GUIButton(Owner.AddComponent("XInterface.GUIButton"));
	FillButton.Caption = FillCaption;
	FillButton.Hint = FillHint;
	FillButton.FontScale = FNS_Small;
	FillButton.OnClick = FillClicked;
	Place(FillButton, PlaceLike, X + W - ButtonW, Y, ButtonW, H * 0.9);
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
	TakesCaption="Takes:"
	FillCaption="FILL BY TYPE"
	FillHint="Add every weapon of the ticked types this list doesn't have yet. Weapons already in it stay. A weapon's type is its weapon key, or Super for heavy weapons."
}
