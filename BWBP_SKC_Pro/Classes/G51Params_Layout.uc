//=============================================================================
// G51Params_Layout.
//
// The values most G51 layout blocks share (24 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class G51Params_Layout extends WeaponParams;

defaultproperties
{
	WeaponBoneScales(0)=(BoneName="IronsLower",Slot=53,Scale=0f)
	WeaponBoneScales(2)=(BoneName="HoloSightUpper",Slot=55,Scale=0f)
	InventorySize=6
}
