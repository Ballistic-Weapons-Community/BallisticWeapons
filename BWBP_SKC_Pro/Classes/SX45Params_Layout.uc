//=============================================================================
// SX45Params_Layout.
//
// The values most SX45 layout blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SX45Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	SightOffset=(X=-15.00,Y=0.00,Z=2.30)
	MagAmmo=15
	InventorySize=3
}
