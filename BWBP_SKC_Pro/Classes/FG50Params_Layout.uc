//=============================================================================
// FG50Params_Layout.
//
// The values most FG50 layout blocks share (9 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FG50Params_Layout extends WeaponParams;

defaultproperties
{
	WeaponBoneScales(0)=(BoneName="Scope",Slot=50,Scale=1f)
	WeaponBoneScales(1)=(BoneName="Holosight",Slot=51,Scale=1f)
	WeaponBoneScales(2)=(BoneName="Support",Slot=52,Scale=0f)
	WeaponBoneScales(3)=(BoneName="LegLeft",Slot=53,Scale=0f)
	WeaponBoneScales(4)=(BoneName="LegRight",Slot=54,Scale=0f)
	SightOffset=(X=3.00,Y=0.00,Z=3.25)
	PlayerSpeedFactor=0.9
	InventorySize=6
	MagAmmo=40
}
