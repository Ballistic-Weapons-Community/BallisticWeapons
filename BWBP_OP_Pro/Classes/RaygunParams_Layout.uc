//=============================================================================
// RaygunParams_Layout.
//
// The values most Raygun layout blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RaygunParams_Layout extends WeaponParams;

defaultproperties
{
	Weight=30
	DisplaceDurationMult=0.75
	InventorySize=5
	SightMoveSpeedFactor=0.9
	SightingTime=0.250000
	SightPivot=(Pitch=450)
	MagAmmo=24
}
