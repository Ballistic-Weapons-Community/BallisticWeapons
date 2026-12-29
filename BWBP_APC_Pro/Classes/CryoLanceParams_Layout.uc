//=============================================================================
// CryoLanceParams_Layout.
//
// The values most CryoLance layout blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CryoLanceParams_Layout extends WeaponParams;

defaultproperties
{
	ReloadAnimRate=1.10000
	PlayerSpeedFactor=1
	PlayerJumpFactor=1
	SightMoveSpeedFactor=0.9
	SightingTime=0.350000
	DisplaceDurationMult=1
	MagAmmo=48
	ViewOffset=(X=15.000000,Y=12.000000,Z=-18.000000)
	ViewPivot=(Pitch=500)
	SightOffset=(X=6.000000,Y=0.000000,Z=28.000000)
	SightPivot=(Pitch=850)
}
