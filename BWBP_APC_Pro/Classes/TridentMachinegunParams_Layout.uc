//=============================================================================
// TridentMachinegunParams_Layout.
//
// The values most TridentMachinegun layout blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class TridentMachinegunParams_Layout extends WeaponParams;

defaultproperties
{
	WeaponBoneScales(0)=(BoneName="Bullet1",Slot=101,Scale=0f)
	PlayerSpeedFactor=0.950000
	PlayerJumpFactor=0.950000
	DisplaceDurationMult=1.25
	SightMoveSpeedFactor=0.8
	MagAmmo=100
	SightingTime=0.45
	InventorySize=6
}
