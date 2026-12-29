//=============================================================================
// MG36TW_Params_Layout.
//
// The values most MG36TW_ layout blocks share (9 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MG36TW_Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	WeaponBoneScales(0)=(BoneName="MagSmall",Slot=30,Scale=1f)
	WeaponBoneScales(1)=(BoneName="mag",Slot=31,Scale=0f)
	WeaponBoneScales(2)=(BoneName="Reciever",Slot=32,Scale=0f)
	PlayerSpeedFactor=0.900000
	SightMoveSpeedFactor=0.500000
	ZoomType=ZT_Logarithmic
}
