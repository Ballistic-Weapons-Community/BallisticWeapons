//=============================================================================
// BC_TabRow
//
// A row of tab buttons that pick one of several things without panels of
// their own: the loadout slot being edited, the team whose weapons are shown.
// Plain buttons in the tab style (a GUITabButton needs a GUITabControl and its
// panel to draw); the active one is kept drawn as focused. OnSwitch tells the owner.
//=============================================================================
class BC_TabRow extends GUI;

var array<GUIButton>		Buttons;
var int					Active;
var GUIComponent		Like;		// placed the way this component is (inside a tab: relative to the tab)
var float				RowX, RowW;	// the row's left and width; each button gets a share by its caption's width
var int					LaidX, LaidY, LaidSig;
var array<string>		Full;		// the captions as given; a "Name (count)" caption drops its count when the row is too short

delegate OnSwitch(BC_TabRow Sender, int Index);

static function BC_TabRow Create(GUIMultiComponent Owner, GUIComponent PlaceLike, float X, float Y, float W, float H, array<string> Captions)
{
	local BC_TabRow R;

	if (Owner == None || Captions.Length == 0)
		return None;
	R = new class'BC_TabRow';
	R.Init(Owner, PlaceLike, X, Y, W, H, Captions);
	return R;
}

function Init(GUIMultiComponent Owner, GUIComponent PlaceLike, float X, float Y, float W, float H, array<string> Captions)
{
	local int i;
	local GUIButton B;
	local float BW;

	Like = PlaceLike;
	RowX = X;
	RowW = W;
	BW = W / Captions.Length;
	for (i = 0; i < Captions.Length; i++)
	{
		B = GUIButton(Owner.AddComponent("XInterface.GUIButton"));
		B.StyleName = "TabButton";
		B.FontScale = FNS_Small;
		B.Style = Owner.Controller.GetStyle(B.StyleName, B.FontScale);
		B.Caption = Captions[i];
		Full[i] = Captions[i];
		B.OnClick = Clicked;
		if (Like != None)
		{
			B.bBoundToParent = Like.bBoundToParent;
			B.bScaleToParent = Like.bScaleToParent;
		}
		B.WinLeft = X + BW * i;
		B.WinTop = Y;
		B.WinWidth = BW;
		B.WinHeight = H;
		B.RenderWeight = 0.6;
		Buttons[i] = B;
	}
	Buttons[0].OnPreDraw = KeepActiveDrawn;
	Select(0);
}

function SetCaption(int i, string S)
{
	if (i >= 0 && i < Buttons.Length)
	{
		Full[i] = S;
		Buttons[i].Caption = S;
		LaidSig = 0;	// lay the row out again next frame
	}
}

function SetHint(int i, string S)
{
	if (i >= 0 && i < Buttons.Length)
		Buttons[i].Hint = S;
}

function Select(int i, optional bool bNotify)
{
	local int j;

	if (i < 0 || i >= Buttons.Length)
		return;
	Active = i;
	for (j = 0; j < Buttons.Length; j++)
		if (j != i && Buttons[j].MenuState == MSAT_Focused)
			Buttons[j].MenuState = MSAT_Blurry;
	if (bNotify)
		OnSwitch(self, i);
}

function SetEnabled(bool bEnable)
{
	local int i;

	for (i = 0; i < Buttons.Length; i++)
	{
		if (bEnable)
			Buttons[i].EnableMe();
		else
			Buttons[i].DisableMe();
	}
}

// Drawn before the row each frame: the active button looks selected whatever the mouse did,
// and the buttons share the row by their captions' widths when the screen or a caption changed
function bool KeepActiveDrawn(Canvas C)
{
	local int i, Sig;

	if (Active >= 0 && Active < Buttons.Length && Buttons[Active].MenuState != MSAT_Disabled)
		Buttons[Active].MenuState = MSAT_Focused;
	Sig = 1;
	for (i = 0; i < Buttons.Length; i++)
		Sig = Sig * 7 + Len(Full[i]) + int(Buttons[i].FontScale) * 3;
	if (C.SizeX == LaidX && C.SizeY == LaidY && Sig == LaidSig)
		return false;
	LaidX = C.SizeX;
	LaidY = C.SizeY;
	LaidSig = Sig;
	return ShareRow(C);
}

// Each button's width: its caption plus the same margin for all, scaled to fill the row. When the row is
// short, the margins shrink first, then "Name (count)" captions drop their counts, then captions drop their
// last word ("Red team" to "Red") if that leaves every caption different
function bool ShareRow(Canvas C)
{
	local int i, Level;
	local float Text, Gap, Left, RowPx, Margin;
	local array<float> Want;

	if (Buttons.Length < 2 || Buttons[0].Style == None || Buttons[0].WinWidth <= 0)
		return false;
	Gap = Buttons[0].ActualHeight();
	RowPx = Buttons[0].ActualWidth() * RowW / Buttons[0].WinWidth;
	for (Level = 0; Level < 3; Level++)
	{
		Text = Measure(C, Want, Level);
		if (Text + Buttons.Length * Gap * 0.3 <= RowPx)
			break;
	}
	if (Level == 3)
		Text = Measure(C, Want, 2);
	if (Text <= 0)
		return false;
	Margin = FMax(0, (RowPx - Text) / Buttons.Length);
	if (Margin > Gap)
		Margin = -1;	// room to spare: widths in proportion to caption plus margin
	Left = RowX;
	for (i = 0; i < Buttons.Length; i++)
	{
		Buttons[i].WinLeft = Left;
		if (Margin < 0)
			Buttons[i].WinWidth = RowW * (Want[i] + Gap) / (Text + Buttons.Length * Gap);
		else
			Buttons[i].WinWidth = RowW * (Want[i] + Margin) / RowPx;
		Left += Buttons[i].WinWidth;
	}
	return true;
}

// Whether the captions fit in a row W wide (counts may go, nothing else)
function bool Fits(Canvas C, float W)
{
	local array<float> Want;

	if (Buttons.Length < 2 || Buttons[0].Style == None || Buttons[0].WinWidth <= 0)
		return true;
	LaidSig = 0;	// Measure changes the captions, so lay the row out again
	return Measure(C, Want, 1) + Buttons.Length * Buttons[0].ActualHeight() * 0.3 <= Buttons[0].ActualWidth() * W / Buttons[0].WinWidth;
}

function SetWidth(float W)
{
	RowW = W;
	LaidSig = 0;
}

// Sets each caption at Level (0 as given, 1 without its count, 2 also without its last word) and returns the
// width of all the captions; Want gets each one's
function float Measure(Canvas C, out array<float> Want, int Level)
{
	local int i, j;
	local float XL, YL, Total;
	local array<string> Shown;

	for (i = 0; i < Buttons.Length; i++)
		Shown[i] = Shorter(Full[i], Min(Level, 1));
	if (Level >= 2)
	{
		for (i = 0; i < Buttons.Length; i++)
			Shown[i] = Shorter(Shown[i], 2);
		for (i = 0; i < Buttons.Length; i++)
			for (j = i + 1; j < Buttons.Length; j++)
				if (Shown[i] ~= Shown[j])
					return Measure(C, Want, 1);	// "Streak 1" and "Streak 2" would both be "Streak"
	}
	for (i = 0; i < Buttons.Length; i++)
	{
		Buttons[i].Caption = Shown[i];
		Buttons[i].Style.TextSize(C, Buttons[i].MenuState, Shown[i], XL, YL, Buttons[i].FontScale);
		Want[i] = XL;
		Total += XL;
	}
	return Total;
}

// Level 1: "Name (count)" without " (count)"; level 2: without the last word, when there is more than one
static function string Shorter(string S, int Level)
{
	local int Cut, Next;

	if (Level == 1)
	{
		Cut = InStr(S, " (");
		if (Cut > 0)
			return Left(S, Cut);
	}
	else if (Level == 2)
	{
		Cut = -1;
		Next = InStr(S, " ");
		while (Next >= 0)
		{
			Cut += Next + 1;
			Next = InStr(Mid(S, Cut + 1), " ");
		}
		if (Cut > 0)
			return Left(S, Cut);
	}
	return S;
}

function bool Clicked(GUIComponent Sender)
{
	local int i;

	for (i = 0; i < Buttons.Length; i++)
		if (Buttons[i] == Sender)
		{
			if (i != Active)
				Select(i, true);
			break;
		}
	return true;
}
