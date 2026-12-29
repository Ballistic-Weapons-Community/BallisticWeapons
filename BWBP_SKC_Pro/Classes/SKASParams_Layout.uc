//=============================================================================
// SKASParams_Layout.
//
// The values most SKAS layout blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SKASParams_Layout extends WeaponParams;

defaultproperties
{
	AllowedCamos(0)=0
	AllowedCamos(1)=1
	AllowedCamos(2)=2
	AllowedCamos(3)=3
	AllowedCamos(4)=4
	AllowedCamos(5)=5
	AllowedCamos(6)=6
	Weight=10
	SightPivot=(Pitch=1024)
	WeaponModes(0)=(ModeName="Automatic",ModeID="WM_FullAuto")
	WeaponModes(1)=(ModeName="Manual",ModeID="WM_SemiAuto",Value=1.000000)
}
