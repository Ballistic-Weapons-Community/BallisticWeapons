//=============================================================================
// RGPXParams_Layout.
//
// The values most RGPX layout blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RGPXParams_Layout extends WeaponParams;

defaultproperties
{
	PlayerJumpFactor=0.9
	SightingTime=0.4
	DisplaceDurationMult=1
	MagAmmo=6
	WeaponBoneScales(0)=(BoneName="Irons",Slot=18,Scale=1f)
	WeaponBoneScales(1)=(BoneName="Scope",Slot=19,Scale=0f)
	WeaponBoneScales(2)=(BoneName="RocketMain",Slot=20,Scale=1f)
	WeaponBoneScales(3)=(BoneName="RocketBig",Slot=21,Scale=0f)
	SightOffset=(X=-5.000000,Y=-26.250000,Z=24.400000)
}
