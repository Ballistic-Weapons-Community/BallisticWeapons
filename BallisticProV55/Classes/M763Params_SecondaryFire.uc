//=============================================================================
// M763Params_SecondaryFire.
//
// The values most M763 SecondaryFire blocks share (6 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M763Params_SecondaryFire extends FireParams;

defaultproperties
{
	TargetState="GasSpray"
	FireInterval=0.750000
	FireAnim="FireCombined"
	FireEndAnim=
	AimedFireAnim="FireCombinedSight"
	FireAnimRate=1.100000
}
