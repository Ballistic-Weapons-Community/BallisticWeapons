//=============================================================================
// leMatParams_Layout.
//
// The values most leMat layout blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class leMatParams_Layout extends WeaponParams;

defaultproperties
{
	SightOffset=(X=-18,Y=-1.5,Z=15.30000)
	SightPivot=(Pitch=512,Roll=-50)
	bAdjustHands=true
	RootAdjust=(Yaw=-350,Pitch=2500)
	WristAdjust=(Yaw=-3000,Pitch=-0000)
	MagAmmo=9
}
