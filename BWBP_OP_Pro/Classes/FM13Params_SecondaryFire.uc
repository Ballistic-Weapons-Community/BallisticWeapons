//=============================================================================
// FM13Params_SecondaryFire.
//
// The values most FM13 SecondaryFire blocks share (8 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FM13Params_SecondaryFire extends FireParams;

defaultproperties
{
	FireInterval=0.750000
	FireEndAnim=
	AimedFireAnim="SightFire"
	FireAnimRate=1.100000
}
