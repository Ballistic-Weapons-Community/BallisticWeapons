//=============================================================================
// MARSParams_Layout.
//
// The values most MARS layout blocks share (9 blocks in Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MARSParams_Layout extends WeaponParams;

defaultproperties
{
	Weight=30
	LayoutMesh=SkeletalMesh'BWBP_SKC_Anim.F2000_FPm'
	InventorySize=6
	MagAmmo=30
	SightOffset=(X=6.50,Y=0.01,Z=0.8)
}
