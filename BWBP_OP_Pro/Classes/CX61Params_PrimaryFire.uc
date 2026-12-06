//=============================================================================
// CX61Params_PrimaryFire.
//
// The values most CX61 PrimaryFire blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CX61Params_PrimaryFire extends FireParams;

defaultproperties
{
	FireAnim="Fire"
	FireEndAnim=
	AimedFireAnim="SightFire"
	FireAnimRate=1.000000
}
