//=============================================================================
// BallisticGunStats.
//
// All the stats of a gun in one file, for every game mode. The gun only needs
//
//	ParamsClasses(0)=Class'M50Stats'
//
// Write the Pro numbers and the gun works in all four modes. The mode rules in
// the game style classes (ShotRules, LayoutRules) give it a starting point, and
// lines in the blocks change what a mode needs. See StatBlock for those lines
// and BallisticProV55.M50Stats for a whole gun.
//
// Guns with a params class per mode still work like before.
//=============================================================================
class BallisticGunStats extends BallisticWeaponParams
    abstract;

var bool							bModeRules;		// Off for guns that were balanced for every mode already

var transient array<WeaponParams>	AllLayouts;		// Layouts and Camos only have the ones of the current mode
var transient array<WeaponCamo>		AllCamos;
var transient class					UsedBy;			// Class the variables here belong to. One that loads later starts with its parent's
var transient int					LiveMode;
var transient int					NumChanges;

// Only used on BallisticGunStats itself: what every gun should be on
var transient int					WantedMode;		// 1 + the mode. 0: no gun was used yet
var transient int					NumWanted;		// Goes up at every mode change

// Everybody who reads the stats goes through BallisticWeapon.GetParams() or has a gun in hand, both call this first
static simulated function UseMode(int Mode)
{
	local int i;

	if (class'BallisticGunStats'.default.WantedMode != Mode + 1)
	{
		class'BallisticGunStats'.default.WantedMode = Mode + 1;
		class'BallisticGunStats'.default.NumWanted++;
	}

	if (default.UsedBy != default.Class)
		FirstUse();
	else if (default.LiveMode == Mode + 1 && default.NumChanges == class'BallisticGunStats'.default.NumWanted)
		return;

	default.LiveMode = Mode + 1;
	default.NumChanges = class'BallisticGunStats'.default.NumWanted;

	default.Layouts.Length = 0;
	for (i = 0; i < default.AllLayouts.Length; i++)
	{
		default.AllLayouts[i].UseMode(Mode, default.bModeRules);
		if (!default.AllLayouts[i].bDisabled)
			default.Layouts[default.Layouts.Length] = default.AllLayouts[i];
	}

	default.Camos.Length = 0;
	for (i = 0; i < default.AllCamos.Length; i++)
	{
		default.AllCamos[i].UseMode(Mode, default.bModeRules);
		if (!default.AllCamos[i].bDisabled)
			default.Camos[default.Camos.Length] = default.AllCamos[i];
	}
}

// A class made from another gun's stats can start with that gun's lists, already cut down to one mode.
// Then the full lists it got from the parent are the right ones.
static simulated function FirstUse()
{
	local int i, j;

	default.UsedBy = default.Class;

	for (i = 0; i < default.Layouts.Length; i++)
	{
		for (j = 0; j < default.AllLayouts.Length; j++)
			if (default.AllLayouts[j] == default.Layouts[i])
				break;
		if (j == default.AllLayouts.Length)
		{
			default.AllLayouts = default.Layouts;
			break;
		}
	}

	for (i = 0; i < default.Camos.Length; i++)
	{
		for (j = 0; j < default.AllCamos.Length; j++)
			if (default.AllCamos[j] == default.Camos[i])
				break;
		if (j == default.AllCamos.Length)
		{
			default.AllCamos = default.Camos;
			break;
		}
	}
}

defaultproperties
{
	bModeRules=True
}
