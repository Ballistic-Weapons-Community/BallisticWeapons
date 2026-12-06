//=============================================================================
// AM67Params_SecondaryFire.
//
// The values most AM67 SecondaryFire blocks share (12 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AM67Params_SecondaryFire extends FireParams;

defaultproperties
{
	FireAnim="Idle"
	FireInterval=10.000000
	AmmoPerFire=0
}
