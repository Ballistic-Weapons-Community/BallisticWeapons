//=============================================================================
// M50Params_Layout.
//
// The values most M50 layout blocks share (19 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M50Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=5
	AllowedCamos(0)=4
	AllowedCamos(1)=5
	AllowedCamos(2)=6
	SightMoveSpeedFactor=0.500000
	InventorySize=7
}
