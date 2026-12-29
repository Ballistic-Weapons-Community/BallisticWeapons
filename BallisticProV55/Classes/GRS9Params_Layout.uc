//=============================================================================
// GRS9Params_Layout.
//
// The values most GRS9 layout blocks share (20 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class GRS9Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	SightOffset=(X=-20,Y=-1.85,Z=26.7)
	bAdjustHands=true
	RootAdjust=(Yaw=-300,Pitch=3000)
	WristAdjust=(Yaw=-3000,Pitch=-000)
	MagAmmo=19
	InventorySize=3
	WeaponModes(0)=(ModeName="Semi",ModeID="WM_SemiAuto",Value=1.000000)
	WeaponModes(1)=(ModeName="Burst",ModeID="WM_BigBurst",Value=3.000000)
}
