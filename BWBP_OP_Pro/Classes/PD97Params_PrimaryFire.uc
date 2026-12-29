//=============================================================================
// PD97Params_PrimaryFire.
//
// The values most PD97 PrimaryFire blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class PD97Params_PrimaryFire extends FireParams;

defaultproperties
{
	FireInterval=0.200000
	PreFireAnim=
	AimedFireAnim="SightFire"
	FireAnimRate=1.100000
}
