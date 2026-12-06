//=============================================================================
// MarlinParams_Layout.
//
// The values most Marlin layout blocks share (16 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MarlinParams_Layout extends WeaponParams;

defaultproperties
{
	Weight=5
	WeaponModes(0)=(ModeName="Lever Action",ModeID="WM_SemiAuto",Value=1.000000)
	WeaponModes(2)=(bUnavailable=True)
	InitialWeaponMode=0
	MagAmmo=8
}
