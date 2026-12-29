//=============================================================================
// SK410Params_Layout.
//
// The values most SK410 layout blocks share (6 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SK410Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=30
	LayoutName="Iron Sights"
	WeaponBoneScales(0)=(BoneName="RDS",Slot=7,Scale=0f)
	SightOffset=(X=-4.00,Y=0.01,Z=1.10)
	SightPivot=(Pitch=150)
	InventorySize=5
	MagAmmo=8
}
