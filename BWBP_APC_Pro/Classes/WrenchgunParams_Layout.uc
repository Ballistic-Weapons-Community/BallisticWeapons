//=============================================================================
// WrenchgunParams_Layout.
//
// The values most Wrenchgun layout blocks share (3 blocks in Arena, Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class WrenchgunParams_Layout extends WeaponParams;

defaultproperties
{
	CockAnimRate=0.700000
	ReloadAnimRate=1.100000
	SightOffset=(X=-40.000000,Y=12.000000,Z=43.000000)
	SightPivot=(Pitch=256)
	ViewOffset=(X=-10.000000,Y=20.000000,Z=-30.000000)
	PlayerSpeedFactor=1.000000
	PlayerJumpFactor=1.000000
	InventorySize=4
	SightMoveSpeedFactor=0.9
	SightingTime=0.350000
	DisplaceDurationMult=1
	MagAmmo=2
}
