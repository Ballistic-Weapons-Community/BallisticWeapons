//=============================================================================
// PD97Params_Layout.
//
// The values most PD97 layout blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class PD97Params_Layout extends WeaponParams;

defaultproperties
{
	SightingTime=0.20000
	DisplaceDurationMult=0.5
	MagAmmo=5
}
