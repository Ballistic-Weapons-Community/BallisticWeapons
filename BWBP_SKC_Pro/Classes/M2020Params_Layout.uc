//=============================================================================
// M2020Params_Layout.
//
// The values most M2020 layout blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M2020Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	ZoomType=ZT_Irons
	MagAmmo=10
}
