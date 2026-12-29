//=============================================================================
// SRS900Params_Layout.
//
// The values most SRS900 layout blocks share (16 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SRS900Params_Layout extends WeaponParams;

defaultproperties
{
	AllowedCamos(0)=0
	AllowedCamos(1)=1
	MagAmmo=20
}
