//=============================================================================
// HVPCMk5Params_PrimaryFire.
//
// The values most HVPCMk5 PrimaryFire blocks share (7 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class HVPCMk5Params_PrimaryFire extends FireParams;

defaultproperties
{
	TargetState="SpreadShot"
	AmmoPerFire=5
	FireAnim="FireAlt"
	AimedFireAnim="SightFire"
	FireEndAnim=
}
