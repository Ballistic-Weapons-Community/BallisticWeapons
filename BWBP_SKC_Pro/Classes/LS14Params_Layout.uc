//=============================================================================
// LS14Params_Layout.
//
// The values most LS14 layout blocks share (14 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class LS14Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	SightMoveSpeedFactor=0.500000
	WeaponBoneScales(0)=(BoneName="Scope",Slot=91,Scale=1f)
}
