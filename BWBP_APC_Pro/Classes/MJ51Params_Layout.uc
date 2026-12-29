//=============================================================================
// MJ51Params_Layout.
//
// The values most MJ51 layout blocks share (8 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MJ51Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	SightOffset=(X=25.000000,Y=-6.4500000,Z=20.5000000)
	SightingTime=0.350000
	SightMoveSpeedFactor=0.8
	WeaponModes(0)=(ModeName="Semi",ModeID="WM_SemiAuto",Value=1.000000,bUnavailable=False)
	InitialWeaponMode=1
	ReloadAnimRate=1.25
	CockAnimRate=1.25
	MagAmmo=30
	InventorySize=6
}
