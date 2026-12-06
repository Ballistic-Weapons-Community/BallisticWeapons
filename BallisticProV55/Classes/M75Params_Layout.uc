//=============================================================================
// M75Params_Layout.
//
// The values most M75 layout blocks share (7 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M75Params_Layout extends WeaponParams;

defaultproperties
{
	LayoutName="X-Ray Scope"
	Weight=70
	AllowedCamos(0)=0
	ZoomType=ZT_Logarithmic
	PlayerSpeedFactor=0.9
	PlayerJumpFactor=0.9
	MagAmmo=5
	InventorySize=10
}
