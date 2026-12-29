//=============================================================================
// AR23Params_Layout.
//
// The values most AR23 layout blocks share (11 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AR23Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	WeaponBoneScales(0)=(BoneName="IronsFront",Slot=50,Scale=0f)
	WeaponBoneScales(1)=(BoneName="IronsRear",Slot=51,Scale=0f)
	InventorySize=7
	MagAmmo=10
}
