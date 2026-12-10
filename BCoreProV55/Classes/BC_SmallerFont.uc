//=============================================================================
// BC_SmallerFont
//
// One step smaller than the menu's small font (UT2SmallFont) from 1024 wide
// up. Under 1024 it stays the same: the next one down (FontSmallText) is a
// tiny pixel font that's hard to read in a list. BC_TextFit gives it to a
// weapon list whose longest name doesn't fit even at the small size
// ("LRGh-90 'Topor' Grenade Launcher" in the narrow Loadout lists). Not
// registered with the controller: BC_TextFit puts it straight into a copy
// of the list's styles.
//=============================================================================
class BC_SmallerFont extends GUIFont;

defaultproperties
{
	KeyName="BCSmallerFont"
	FontArrayNames(0)="2K4Fonts.FontSmallText"
	FontArrayNames(1)="2K4Fonts.Verdana8"
	FontArrayNames(2)="2K4Fonts.Verdana8"
	FontArrayNames(3)="2K4Fonts.Verdana10"
	FontArrayNames(4)="2K4Fonts.Verdana12"
}
