//=============================================================================
// BC_TextFit
//
// Keeps the text of a Ballistic menu page fitting its boxes at every
// resolution. The game picks menu fonts by screen width in steps (one size
// from 1280 to 1599 wide, the biggest from 1600 up), while boxes grow with
// the screen. So text is tightest right above each step (800, 1024, 1280,
// 1600 wide), short screens (16:9) squeeze rows, and from 1600 up the text
// stops growing and looks small on 1440p and 4K screens.
//
// Attach(Page) once, from the page's InitComponent. After each draw the page
// checks whether the screen size or any caption changed; if so, every label,
// button, list and drop-down under it gets the font size it was made with,
// smaller where its text doesn't fit its box, or a bit bigger on screens
// 1300 px high or more where that still fits. Medium text gets MediumFont
// there, the Large font looked way too big. Controls side by side
// in a row (same kind, style and size) all take the row's smallest size, and
// option captions share one size across the page, so columns match.
// A list whose longest row doesn't fit even at the small size draws that
// size one step smaller (BC_SmallerFont, in copies of its styles).
// Drop-downs size their text by their widest item. An option whose caption
// the engine sizes to its text (bAutoSizeCaption), or whose field has a share
// of its own, keeps its field at least FieldRoom wide: a long caption or a
// small screen used to squeeze a drop-down to a sliver and cut "2048" to "8".
//
// Sizes: a control with a style steps through its style's Small / Medium /
// Large fonts (FontScale). A label without a style draws in its TextFont and
// ignores FontScale, so it steps through UT2SmallFont / UT2MenuFont /
// UT2LargeFont. Controls made with any other font are left alone.
//=============================================================================
class BC_TextFit extends Object;

struct FitEntry
{
	var GUIComponent	C;
	var int				Size;	// the size it was made with: 0 small, 1 medium, 2 large
};

var GUIComponent		Root;
var array<FitEntry>		Made;

struct FitPick
{
	var GUIComponent	C;
	var int				Size;
	var string			Key;	// controls with the same key form a row and get the same size
};
var array<FitPick>		Picks;

// Options with a field (drop-down, number box) whose caption the engine sizes to its text: a long caption left the
// field a sliver. These get a caption as wide as their text, but never so wide the field is under FieldRoom
struct CapEntry
{
	var GUIMenuOption	O;
	var float			Orig;		// the CaptionWidth it was made with
	var float			OrigField;	// its ComponentWidth: a share of the width (0 to 1), or -1 for whatever the caption leaves
};
var array<CapEntry>		Caps;

// Lists whose longest row doesn't fit even at the small size draw their small size one step smaller: copies of their
// styles with BC_SmallerFont in the small slots, swapped in and out as the screen changes
struct ListEntry
{
	var GUIList			L;
	var GUIStyles		Style, Sel, Sec;		// the styles it was made with
	var GUIStyles		TStyle, TSel, TSec;		// their copies with the smaller font
	var bool			bSmaller;				// the copies are in use
};
var array<ListEntry>	Lists;

// Copies of the styles medium labels and buttons use, with BigFont in the large slots
struct BigEntry
{
	var GUIStyles	Style, Big;
};
var array<BigEntry>		Bigs;
var BC_SmallerFont		SmallerFont;
var int					LastX, LastY, LastSig, Frame;
var bool				bFitting;

var string				LabelFonts[3];
var string				BigFont;	// what medium text gets on big screens
var float				Pad;		// share of a box's width left free beside the text
var float				TallLimit;	// a font's cell may be this many times its box's height
var int					BigScreenY;	// from this screen height, a bit bigger where it fits

static function BC_TextFit Attach(GUIComponent Page)
{
	local BC_TextFit F;

	if (Page == None)
		return None;
	F = new class'BC_TextFit';
	F.Root = Page;
	Page.OnRendered = F.Rendered;
	return F;
}

// Runs after the page drew: a change in size or captions shows next frame
function Rendered(Canvas C)
{
	local int Sig;

	if (Root == None || bFitting)
		return;
	if (C.SizeX == LastX && C.SizeY == LastY && ++Frame % 8 != 0)
		return;
	Sig = Signature(Root);
	if (C.SizeX == LastX && C.SizeY == LastY && Sig == LastSig)
		return;
	LastX = C.SizeX;
	LastY = C.SizeY;
	LastSig = Sig;
	bFitting = true;
	FitAll(C, Root);
	bFitting = false;
}

// What decides the fit: which controls show and how long their captions are
function int Signature(GUIComponent X)
{
	local GUIMultiComponent M;
	local int i, S;

	if (X == None || !X.bVisible)
		return 0;
	S = 1;
	if (GUILabel(X) != None)
		S += Len(GUILabel(X).Caption) * 7;
	else if (GUIButton(X) != None)
		S += Len(GUIButton(X).Caption) * 5;
	else if (GUIList(X) != None)
		S += GUIList(X).ItemCount * 3;
	else if (GUIComboBox(X) != None && GUIComboBox(X).List != None)
		S += GUIComboBox(X).List.ItemCount * 11 + Len(GUIComboBox(X).List.Get());	// its items change with the gun shown
	else if (NumberBox(X) != None)
		S += Len(NumberBox(X).TextStr) * 13;
	M = GUIMultiComponent(X);
	if (M != None)
		for (i = 0; i < M.Controls.Length; i++)
			S = S * 3 + Signature(M.Controls[i]);
	return S;
}

function FitAll(Canvas C, GUIComponent X)
{
	local int i, j, Least;

	Picks.Length = 0;
	Pick(C, X);
	// a row of like controls (same kind, style and made size, same top and height) gets one size: the smallest
	for (i = 0; i < Picks.Length; i++)
	{
		Least = Picks[i].Size;
		for (j = 0; j < Picks.Length; j++)
			if (Picks[j].Key == Picks[i].Key && Picks[j].Size < Least)
				Least = Picks[j].Size;
		SetSize(Picks[i].C, Least);
	}
	Picks.Length = 0;
	for (i = 0; i < Caps.Length; i++)
		if (Caps[i].O != None && Caps[i].O.bVisible)
			CapCaption(C, Caps[i]);
}

// The room an option's field needs: a drop-down 4 times its height, a whole number box 3.8 times (four digits beside
// its +/- buttons), a decimal one 3.2 times ("1.00") (0: not one of these)
function float FieldRoom(GUIMenuOption O)
{
	if (O == None || O.bVerticalLayout || O.bSquare || O.CaptionWidth <= 0 || O.CaptionWidth > 1)
		return 0;
	if (moComboBox(O) != None || moEditBox(O) != None)
		return O.ActualHeight() * 4;
	if (moNumericEdit(O) != None)
		return O.ActualHeight() * 3.8;
	if (moFloatEdit(O) != None)
		return O.ActualHeight() * 3.2;
	return 0;
}

// The share of the option's width its field gets: a field with a share of its own grows to FieldRoom (at most 0.6),
// one that takes what the caption leaves gets at least FieldRoom, unless the caption was made wider than that
function float FieldShare(CapEntry E)
{
	local float AW;

	AW = E.O.ActualWidth();
	if (AW <= 0)
		return 0;
	if (E.OrigField > 0 && E.OrigField < 1)
		return FMin(FMax(E.OrigField, FieldRoom(E.O) / AW), 0.6);
	return FMin(FieldRoom(E.O) / AW, 1 - E.Orig);
}

// Its index in Caps, added the first time (options with a field that has a share of its own, or whose caption the
// engine sizes to its text)
function int CapOf(GUIMenuOption O)
{
	local int i;

	for (i = 0; i < Caps.Length; i++)
		if (Caps[i].O == O)
			return i;
	if (FieldRoom(O) <= 0 || !(O.bAutoSizeCaption || (O.ComponentWidth > 0 && O.ComponentWidth < 1)))
		return -1;
	Caps.Length = i + 1;
	Caps[i].O = O;
	Caps[i].Orig = O.CaptionWidth;
	Caps[i].OrigField = O.ComponentWidth;
	return i;
}

function CapCaption(Canvas C, CapEntry E)
{
	local float XL, YL, AW, Most;

	AW = E.O.ActualWidth();
	if (AW <= 0 || E.O.MyLabel == None || !TextOf(C, E.O.MyLabel, XL, YL))
		return;
	Most = 1 - FieldShare(E);
	if (E.OrigField > 0 && E.OrigField < 1)
		E.O.ComponentWidth = FieldShare(E);
	E.O.bAutoSizeCaption = false;
	E.O.CaptionWidth = FMin(FMax(XL * 1.05 / AW, E.Orig), Most);
	// the field was drawn narrower before this and its edit box only ever scrolls on: show from the first letter
	if (EditOf(E.O) != None)
		EditOf(E.O).FirstVis = 0;
}

function GUIEditBox EditOf(GUIMenuOption O)
{
	if (moFloatEdit(O) != None && moFloatEdit(O).MyNumericEdit != None)
		return moFloatEdit(O).MyNumericEdit.MyEditBox;
	if (moNumericEdit(O) != None && moNumericEdit(O).MyNumericEdit != None)
		return moNumericEdit(O).MyNumericEdit.MyEditBox;
	if (moComboBox(O) != None && moComboBox(O).MyComboBox != None)
		return moComboBox(O).MyComboBox.Edit;
	if (moEditBox(O) != None)
		return moEditBox(O).MyEditBox;
	return None;
}

// The size of a label's caption in the font it has now
function bool TextOf(Canvas C, GUILabel L, out float XL, out float YL)
{
	local GUIFont GF;

	if (L.Style != None)
	{
		L.Style.TextSize(C, L.MenuState, L.Caption, XL, YL, L.FontScale);
		return true;
	}
	GF = L.Controller.GetMenuFont(L.TextFont);
	if (GF == None || GF.GetFont(C.SizeX) == None)
		return false;
	C.Font = GF.GetFont(C.SizeX);
	C.TextSize(L.Caption, XL, YL);
	return true;
}

// Works out each control's size into Picks
function Pick(Canvas C, GUIComponent X)
{
	local GUIMultiComponent M;
	local int i, S;

	if (X == None || !X.bVisible || GUIScrollBarBase(X) != None || GUIEditBox(X) != None)
		return;
	if (GUIMenuOption(X) != None)
		CapOf(GUIMenuOption(X));
	if (NumberBox(X) != None)
	{
		// its value is all it shows: one size for every number box on the page
		S = FitNumber(C, NumberBox(X));
		if (S >= 0)
		{
			Picks.Length = Picks.Length + 1;
			Picks[Picks.Length - 1].C = NumberBox(X);
			Picks[Picks.Length - 1].Size = S;
			Picks[Picks.Length - 1].Key = "num" $ MadeSize(NumberBox(X));
		}
		return;
	}
	if (GUIComboBox(X) != None)
	{
		// its text box shows one of its list's items: the widest one decides, like a list
		S = FitCombo(C, GUIComboBox(X));
		if (S >= 0)
		{
			Picks.Length = Picks.Length + 1;
			Picks[Picks.Length - 1].C = GUIComboBox(X).Edit;
			Picks[Picks.Length - 1].Size = S;
			Picks[Picks.Length - 1].Key = RowKey(GUIComboBox(X).Edit);
		}
		return;
	}
	S = -1;
	if (GUILabel(X) != None)
		S = FitLabel(C, GUILabel(X));
	else if (GUIButton(X) != None && GUITabButton(X) == None && !GUIButton(X).bAutoSize)
		S = FitButton(C, GUIButton(X));
	else if (GUIList(X) != None)
		S = FitList(C, GUIList(X));
	if (S >= 0)
	{
		Picks.Length = Picks.Length + 1;
		Picks[Picks.Length - 1].C = X;
		Picks[Picks.Length - 1].Size = S;
		Picks[Picks.Length - 1].Key = RowKey(X);
	}
	M = GUIMultiComponent(X);
	if (M != None)
		for (i = 0; i < M.Controls.Length; i++)
			Pick(C, M.Controls[i]);
}

function string RowKey(GUIComponent X)
{
	local string K;
	local GUIMenuOption O;

	if (GUIList(X) != None)
		return "list" $ X.Name;		// each list on its own
	O = GUIMenuOption(X.MenuOwner);
	if (O != None && O.MyLabel == X)	// option captions: one size for the page, so columns match
		return "opt" $ MadeSize(X);
	K = string(X.Class.Name);
	if (GUIButton(X) != None)
		K = "btn";
	else if (GUILabel(X) != None)
		K = "lab";
	if (X.Style != None)
		K = K $ X.Style.KeyName;
	return K $ "|" $ MadeSize(X) $ "|" $ int(X.ActualTop() / 3) $ "|" $ int(X.ActualHeight() / 3);
}

// The font a label without a style draws in at this size
function string LabelFont(GUIComponent X, int S)
{
	if (S == 2 && MadeSize(X) == 1)
		return BigFont;
	return LabelFonts[S];
}

// Gives a medium label or button the copy of its style that has BigFont as the large font
function UseBig(GUIComponent X)
{
	local int i;

	for (i = 0; i < Bigs.Length; i++)
	{
		if (X.Style == Bigs[i].Big)
			return;
		if (X.Style == Bigs[i].Style)
			break;
	}
	if (i == Bigs.Length)
	{
		Bigs.Length = i + 1;
		Bigs[i].Style = X.Style;
		Bigs[i].Big = FontCopy(X.Style, None, X.Controller.GetMenuFont(BigFont), 10);
	}
	X.Style = Bigs[i].Big;
}

function SetSize(GUIComponent X, int S)
{
	if (GUILabel(X) != None && X.Style == None)
		GUILabel(X).TextFont = LabelFont(X, S);
	else
		X.FontScale = ScaleOf(S);
	if (GUIEditBox(X) != None)
		GUIEditBox(X).FirstVis = 0;	// it only ever scrolls on: start from the first letter again
}

// The size a control was made with (-1: a font we leave alone)
function int MadeSize(GUIComponent X)
{
	local int i, S;

	for (i = 0; i < Made.Length; i++)
		if (Made[i].C == X)
			return Made[i].Size;
	S = -1;
	if (X.Style != None)
		S = int(X.FontScale);
	else if (GUILabel(X) != None)
	{
		for (i = 0; i < 3; i++)
			if (GUILabel(X).TextFont ~= LabelFonts[i])
				S = i;
	}
	Made.Length = Made.Length + 1;
	Made[Made.Length - 1].C = X;
	Made[Made.Length - 1].Size = S;
	return S;
}

function GUI.eFontScale ScaleOf(int S)
{
	switch (S)
	{
		case 0:		return FNS_Small;
		case 2:		return FNS_Large;
	}
	return FNS_Medium;
}

// The size to try first: one up on big screens
function int FirstSize(Canvas C, int Size)
{
	if (C.SizeY >= BigScreenY)
		return Min(Size + 1, 2);
	return Size;
}

// The width a control's text gets. A menu option's caption may stretch over its field
// (bAutoSizeCaption), so it is measured against its own share of the option.
function float BoxWidth(GUIComponent X)
{
	local GUIMenuOption O;
	local int i;

	O = GUIMenuOption(X.MenuOwner);
	if (O != None && O.MyLabel == X)
	{
		i = CapOf(O);
		if (i >= 0)		// its caption can grow until the field is at its least
			return O.ActualWidth() * (1 - FieldShare(Caps[i]));
	}
	if (O != None && O.MyLabel == X && !O.bVerticalLayout && O.CaptionWidth > 0 && O.CaptionWidth < 1)
		return O.ActualWidth() * O.CaptionWidth;
	return X.ActualWidth();
}

function bool Fits(float XL, float YL, GUIComponent X)
{
	return XL <= BoxWidth(X) * (1.0 - Pad) && YL <= X.ActualHeight() * TallLimit;
}

function int FitLabel(Canvas C, GUILabel L)
{
	local int Size, S;
	local float XL, YL;
	local GUIFont GF;
	local Font F;

	if (L.Caption == "" || L.bMultiLine)
		return -1;
	Size = MadeSize(L);
	if (Size < 0)
		return -1;
	if (Size == 1 && L.Style != None && C.SizeY >= BigScreenY)
		UseBig(L);
	for (S = FirstSize(C, Size); S > 0; S--)
	{
		if (L.Style != None)
			L.Style.TextSize(C, L.MenuState, L.Caption, XL, YL, ScaleOf(S));
		else
		{
			GF = L.Controller.GetMenuFont(LabelFont(L, S));
			if (GF == None)
				continue;
			F = GF.GetFont(C.SizeX);
			if (F == None)
				continue;
			C.Font = F;
			C.TextSize(L.Caption, XL, YL);
		}
		if (Fits(XL, YL, L))
			break;
	}
	return S;
}

function int FitButton(Canvas C, GUIButton B)
{
	local int Size, S;
	local float XL, YL;

	if (B.Caption == "" || B.Style == None)
		return -1;
	Size = MadeSize(B);
	if (Size < 0)
		return -1;
	if (Size == 1 && C.SizeY >= BigScreenY)
		UseBig(B);
	for (S = FirstSize(C, Size); S > 0; S--)
	{
		B.Style.TextSize(C, B.MenuState, B.Caption, XL, YL, ScaleOf(S));
		if (Fits(XL, YL, B))
			break;
	}
	return S;
}

// Drop-downs: the widest of the list's items and the text shown decides, and it only gets smaller
// The edit box of a number box (whole or decimal), or None
function GUIEditBox NumberBox(GUIComponent X)
{
	if (GUINumericEdit(X) != None)
		return GUINumericEdit(X).MyEditBox;
	if (GUIFloatEdit(X) != None)
		return GUIFloatEdit(X).MyEditBox;
	return None;
}

// A number box's value in the biggest size it fits ("2048" was cut to "8" on small screens)
function int FitNumber(Canvas C, GUIEditBox E)
{
	local int Size, S;
	local float XL, YL;

	if (E == None || E.Style == None)
		return -1;
	Size = MadeSize(E);
	if (Size < 0)
		return -1;
	for (S = Size; S > 0; S--)
	{
		E.Style.TextSize(C, E.MenuState, E.TextStr, XL, YL, ScaleOf(S));
		if (Fits(XL, YL, E))
			break;
	}
	return S;
}

function int FitCombo(Canvas C, GUIComboBox B)
{
	local int Size, S, i;
	local float XL, YL, MaxXL, MaxYL;
	local GUIEditBox E;

	E = B.Edit;
	if (E == None || E.Style == None || B.List == None)
		return -1;
	Size = MadeSize(E);
	if (Size < 0)
		return -1;
	for (S = Size; S > 0; S--)
	{
		E.Style.TextSize(C, E.MenuState, E.TextStr, MaxXL, MaxYL, ScaleOf(S));
		for (i = 0; i < B.List.ItemCount; i++)
		{
			E.Style.TextSize(C, E.MenuState, B.List.GetItemAtIndex(i), XL, YL, ScaleOf(S));
			MaxXL = FMax(MaxXL, XL);
		}
		if (Fits(MaxXL, MaxYL, E))
			break;
	}
	return S;
}

// Lists: the widest row decides, and rows only get smaller, never bigger
function int FitList(Canvas C, GUIList L)
{
	local int Size, S, i, E;
	local float XL, YL, MaxXL;

	if (L.Style == None || L.ItemCount == 0)
		return -1;
	Size = MadeSize(L);
	if (Size < 0)
		return -1;
	E = ListOf(L);
	for (S = Size; S >= 0; S--)
	{
		MaxXL = 0;
		for (i = 0; i < L.ItemCount; i++)
		{
			Lists[E].Style.TextSize(C, MSAT_Blurry, L.GetItemAtIndex(i), XL, YL, ScaleOf(S));
			if (XL > MaxXL)
				MaxXL = XL;
		}
		if (MaxXL <= L.ActualWidth() * (1.0 - Pad) || S == 0)
			break;
	}
	// still too wide at the small size: the small size draws one step smaller
	UseSmaller(E, S == 0 && MaxXL > L.ActualWidth() * (1.0 - Pad));
	return S;
}

// Its index in Lists, added the first time with the styles it has now
function int ListOf(GUIList L)
{
	local int i;

	for (i = 0; i < Lists.Length; i++)
		if (Lists[i].L == L)
			return i;
	Lists.Length = i + 1;
	Lists[i].L = L;
	Lists[i].Style = L.Style;
	Lists[i].Sel = L.SelectedStyle;
	Lists[i].Sec = L.SectionStyle;
	return i;
}

function UseSmaller(int E, bool bOn)
{
	local GUIList L;

	L = Lists[E].L;
	if (bOn)
	{
		if (SmallerFont == None)
			SmallerFont = new class'BC_SmallerFont';
		// copied each time, so a change to the list's own style since the last fit shows up
		Lists[E].TStyle = SmallerCopy(Lists[E].Style, Lists[E].TStyle);
		Lists[E].TSel = SmallerCopy(Lists[E].Sel, Lists[E].TSel);
		Lists[E].TSec = SmallerCopy(Lists[E].Sec, Lists[E].TSec);
		L.Style = Lists[E].TStyle;
		L.SelectedStyle = Lists[E].TSel;
		L.SectionStyle = Lists[E].TSec;
	}
	else if (Lists[E].bSmaller)
	{
		L.Style = Lists[E].Style;
		L.SelectedStyle = Lists[E].Sel;
		L.SectionStyle = Lists[E].Sec;
	}
	Lists[E].bSmaller = bOn;
}

// A copy of a style (into Into when there is one) with BC_SmallerFont in its five small slots
function GUIStyles SmallerCopy(GUIStyles Src, GUIStyles Into)
{
	return FontCopy(Src, Into, SmallerFont, 0);
}

// The same with any font. First is the first of its five slots: 0 small, 5 medium, 10 large
function GUIStyles FontCopy(GUIStyles Src, GUIStyles Into, GUIFont F, int First)
{
	local int i;

	if (Src == None)
		return None;
	if (Into == None || Into.Class != Src.Class)
		Into = new(None) Src.Class;
	Into.Controller = Src.Controller;
	for (i = 0; i < 15; i++)
		Into.Fonts[i] = Src.Fonts[i];
	for (i = 0; i < 5; i++)
	{
		Into.Fonts[First + i] = F;
		Into.FontColors[i] = Src.FontColors[i];
		Into.FontBKColors[i] = Src.FontBKColors[i];
		Into.ImgColors[i] = Src.ImgColors[i];
		Into.RStyles[i] = Src.RStyles[i];
		Into.Images[i] = Src.Images[i];
		Into.ImgStyle[i] = Src.ImgStyle[i];
		Into.ImgWidths[i] = Src.ImgWidths[i];
		Into.ImgHeights[i] = Src.ImgHeights[i];
	}
	for (i = 0; i < 4; i++)
		Into.BorderOffsets[i] = Src.BorderOffsets[i];
	Into.OnDraw = Src.OnDraw;
	Into.OnDrawText = Src.OnDrawText;
	return Into;
}

defaultproperties
{
	LabelFonts(0)="UT2SmallFont"
	LabelFonts(1)="UT2MenuFont"
	LabelFonts(2)="UT2LargeFont"
	BigFont="MediumFont"
	Pad=0.04
	TallLimit=1.45
	BigScreenY=1300
}
