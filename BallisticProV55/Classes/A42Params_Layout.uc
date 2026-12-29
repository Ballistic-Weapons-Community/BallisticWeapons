//=============================================================================
// A42Params_Layout.
//
// The values most A42 layout blocks share (7 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A42Params_Layout extends WeaponParams;

defaultproperties
{
	LayoutName="Standard"
	Weight=30
	AllowedCamos(0)=0
	MagAmmo=40
	InventorySize=2
	SightingTime=0.200000
	SightOffset=(X=-80.000000,Y=-6.000000,Z=18.250000)
	SightPivot=(Pitch=1024)
}
