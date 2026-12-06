//=============================================================================
// RS04Params_Layout.
//
// The values most RS04 layout blocks share (16 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RS04Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	SightPivot=(Roll=-256)
	MagAmmo=10
	InventorySize=2
}
