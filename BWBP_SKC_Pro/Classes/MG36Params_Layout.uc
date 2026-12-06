//=============================================================================
// MG36Params_Layout.
//
// The values most MG36 layout blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MG36Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	WeaponBoneScales(0)=(BoneName="MagSmall",Slot=30,Scale=1f)
	WeaponBoneScales(1)=(BoneName="MagDrum",Slot=31,Scale=0f)
	WeaponBoneScales(2)=(BoneName="Reciever",Slot=32,Scale=0f)
	ZoomType=ZT_Logarithmic
}
