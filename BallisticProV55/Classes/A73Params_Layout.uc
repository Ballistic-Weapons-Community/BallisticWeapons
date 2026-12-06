//=============================================================================
// A73Params_Layout.
//
// The values most A73 layout blocks share (9 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A73Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	MagAmmo=32
	SightPivot=(Pitch=450)
	InventorySize=6
}
