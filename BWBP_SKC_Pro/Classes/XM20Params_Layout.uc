//=============================================================================
// XM20Params_Layout.
//
// The values most XM20 layout blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class XM20Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	AllowedCamos(0)=0
	AllowedCamos(1)=1
	WeaponBoneScales(1)=(BoneName="Prototype",Slot=59,Scale=0f)
	ZoomType=ZT_Fixed
	InventorySize=6
}
