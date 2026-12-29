//=============================================================================
// SRS900Params_PrimaryFire.
//
// The values most SRS900 PrimaryFire blocks share (10 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SRS900Params_PrimaryFire extends FireParams;

defaultproperties
{
	FireInterval=0.25000
	FireEndAnim=
	AimedFireAnim="AimedFire"
}
