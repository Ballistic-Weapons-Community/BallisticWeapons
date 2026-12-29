//=============================================================================
// RS8Params_Layout.
//
// The values most RS8 layout blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RS8Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	AllowedCamos(0)=0
	AllowedCamos(1)=1
	AllowedCamos(2)=2
	bAdjustHands=true
	RootAdjust=(Yaw=-290,Pitch=3000)
	WristAdjust=(Yaw=-3000,Pitch=-000)
}
