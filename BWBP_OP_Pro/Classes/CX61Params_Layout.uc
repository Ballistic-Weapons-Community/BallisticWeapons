//=============================================================================
// CX61Params_Layout.
//
// The values most CX61 layout blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CX61Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=30
	InventorySize=6
	DisplaceDurationMult=1
	WeaponModes(2)=(bUnavailable=True)
	InitialWeaponMode=0
}
