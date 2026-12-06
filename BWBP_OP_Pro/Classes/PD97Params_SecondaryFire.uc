//=============================================================================
// PD97Params_SecondaryFire.
//
// The values most PD97 SecondaryFire blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class PD97Params_SecondaryFire extends FireParams;

defaultproperties
{
	AmmoPerFire=1
	PreFireAnim=
	FireAnim="TazerFire"
}
