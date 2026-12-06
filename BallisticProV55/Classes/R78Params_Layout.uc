//=============================================================================
// R78Params_Layout.
//
// The values most R78 layout blocks share (9 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class R78Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	WeaponBoneScales(0)=(BoneName="Scope",Slot=6,Scale=1f)
	SightOffset=(X=-1.500000,Y=-0.5,Z=5.30000)
	SightMoveSpeedFactor=0.500000
	MagAmmo=5
	InventorySize=7
}
