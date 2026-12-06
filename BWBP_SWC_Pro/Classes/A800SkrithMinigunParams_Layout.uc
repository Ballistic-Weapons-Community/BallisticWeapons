//=============================================================================
// A800SkrithMinigunParams_Layout.
//
// The values most A800SkrithMinigun layout blocks share (9 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A800SkrithMinigunParams_Layout extends WeaponParams;

defaultproperties
{
	Weight=30
	SightingTime=0.600000
	SightMoveSpeedFactor=0.75
	ZoomType=ZT_Logarithmic
	PlayerSpeedFactor=0.750000
	PlayerJumpFactor=0.750000
	SightOffset=(X=-30.000000,Y=-25.000000,Z=6.500000)
	SightPivot=(Roll=-1900)
	ViewOffset=(X=20.000000,Y=20.000000,Z=-15.000000)
	ViewPivot=(Roll=-256)
	ReloadAnimRate=1.300000
}
