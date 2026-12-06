//=============================================================================
// FM13Params_Layout.
//
// The values most FM13 layout blocks share (8 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FM13Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=30
	SightMoveSpeedFactor=0.6
	SightingTime=0.350000
	ViewOffset=(X=0.000000,Y=13.000000,Z=-23.000000)
	SightOffset=(X=-5.000000,Y=-0.100000,Z=27.000000)
	SightPivot=(Pitch=128)
}
