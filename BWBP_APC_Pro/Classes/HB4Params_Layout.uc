//=============================================================================
// HB4Params_Layout.
//
// The values most HB4 layout blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class HB4Params_Layout extends WeaponParams;

defaultproperties
{
	ReloadAnimRate=1.250000
	PlayerSpeedFactor=0.95
	PlayerJumpFactor=0.95
	InventorySize=2
	SightMoveSpeedFactor=0.9
	SightingTime=0.40000
	SightOffset=(X=10.000000,Y=-5.515000,Z=10.420000)
	DisplaceDurationMult=1
	MagAmmo=3
}
