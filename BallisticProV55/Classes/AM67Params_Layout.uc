//=============================================================================
// AM67Params_Layout.
//
// The values most AM67 layout blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AM67Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=2
	WeaponBoneScales(0)=(BoneName="Sight",Slot=12,Scale=0f)
	SightOffset=(X=-24,Y=0.06,Z=2.5)
	MagAmmo=9
	InventorySize=4
}
