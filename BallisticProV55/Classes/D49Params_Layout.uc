//=============================================================================
// D49Params_Layout.
//
// The values most D49 layout blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class D49Params_Layout extends WeaponParams;

defaultproperties
{
	WeaponBoneScales(1)=(BoneName="ShortBarrel",Slot=51,Scale=0f)
	MagAmmo=6
	InventorySize=3
}
