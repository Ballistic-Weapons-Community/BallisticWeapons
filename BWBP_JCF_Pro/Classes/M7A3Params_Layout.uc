//=============================================================================
// M7A3Params_Layout.
//
// The values most M7A3 layout blocks share (16 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M7A3Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=30
	WeaponBoneScales(0)=(BoneName="RDS",Slot=14,Scale=1f)
	WeaponBoneScales(1)=(BoneName="Scope",Slot=16,Scale=0f)
	SightOffset=(X=-3.000000,Y=-0.440000,Z=10.70000)
	SightingTime=0.25
	ZoomType=ZT_Irons
}
