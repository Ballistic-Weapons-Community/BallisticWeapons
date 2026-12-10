//=============================================================================
// BC_TypeCheckBox
//
// A weapon type check box of BC_WeaponTypeRow: box on the left, name on the
// right. The engine puts the name right against the box, so this moves it
// over by a bit after each layout.
//=============================================================================
class BC_TypeCheckBox extends moCheckBox;

var() float		GapScale;	// the gap between box and name, in box widths

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	Super.InitComponent(MyController, MyOwner);
	MyLabel.OnPreDraw = LabelPreDraw;
}

// The option sets its label's place in pixels just before this runs, every frame
function bool LabelPreDraw(Canvas C)
{
	local float Gap;

	Gap = MyComponent.ActualWidth() * GapScale;
	MyLabel.WinLeft += Gap;
	MyLabel.WinWidth = FMax(MyLabel.WinWidth - Gap, 0);
	return false;
}

defaultproperties
{
	GapScale=0.4
}
