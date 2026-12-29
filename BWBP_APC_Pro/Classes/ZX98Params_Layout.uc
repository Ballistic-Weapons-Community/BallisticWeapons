//=============================================================================
// ZX98Params_Layout.
//
// The values most ZX98 layout blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class ZX98Params_Layout extends WeaponParams;

defaultproperties
{
	ZoomType=ZT_Fixed
	SightOffset=(X=-10.000000,Y=-0.430000,Z=12.375000)
	SightPivot=(Pitch=64)
	PlayerSpeedFactor=0.95
	PlayerJumpFactor=0.95
	InventorySize=7
	SightMoveSpeedFactor=0.9
	SightingTime=0.450000
	DisplaceDurationMult=1
}
