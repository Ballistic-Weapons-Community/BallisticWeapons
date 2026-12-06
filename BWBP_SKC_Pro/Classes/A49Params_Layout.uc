//=============================================================================
// A49Params_Layout.
//
// The values most A49 layout blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A49Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	SightingTime=0.20000
	WeaponModes(1)=(ModeName="Rapid Burst",ModeID="WM_BigBurst",Value=2.000000,bUnavailable=True)
	WeaponModes(2)=(ModeName="Rapid Fire",ModeID="WM_FullAuto",bUnavailable=True)
	InitialWeaponMode=0
}
