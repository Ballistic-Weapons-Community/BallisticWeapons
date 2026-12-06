//=============================================================================
// M99TW_Params_Layout.
//
// The values most M99TW_ layout blocks share (3 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M99TW_Params_Layout extends WeaponParams;

defaultproperties
{
	InventorySize=12
	SightMoveSpeedFactor=0.8
	SightingTime=0.010000
	DisplaceDurationMult=1.25
	MagAmmo=1
	PlayerSpeedFactor=0.850000
	PlayerJumpFactor=0.880000
	SightOffset=(X=-10.000000,Y=-2.000000,Z=12.000000)
	SightPivot=(Roll=-1024)
	ZoomType=ZT_Logarithmic
}
