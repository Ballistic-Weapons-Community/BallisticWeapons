//=============================================================================
// X82Params_Layout.
//
// The values most X82 layout blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class X82Params_Layout extends WeaponParams;

defaultproperties
{
	SightMoveSpeedFactor=0.500000
	SightPivot=(Roll=-1024)
	PlayerSpeedFactor=0.9
	MagAmmo=5
}
