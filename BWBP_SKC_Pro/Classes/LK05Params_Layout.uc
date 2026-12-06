//=============================================================================
// LK05Params_Layout.
//
// The values most LK05 layout blocks share (14 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class LK05Params_Layout extends WeaponParams;

defaultproperties
{
	Weight=10
	SightOffset=(X=1.5,Y=0,Z=2.16)
	WeaponBoneScales(0)=(BoneName="IronsRear",Slot=55,Scale=0f)
	InventorySize=6
	SightMoveSpeedFactor=0.500000
}
