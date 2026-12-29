//=============================================================================
// SRXParams_Layout.
//
// The values most SRX layout blocks share (16 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SRXParams_Layout extends WeaponParams;

defaultproperties
{
	WeaponBoneScales(0)=(BoneName="Sight",Slot=53,Scale=0f)
	MagAmmo=20
}
