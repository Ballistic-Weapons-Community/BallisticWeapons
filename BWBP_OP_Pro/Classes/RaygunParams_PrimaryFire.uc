//=============================================================================
// RaygunParams_PrimaryFire.
//
// The values most Raygun PrimaryFire blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RaygunParams_PrimaryFire extends FireParams;

defaultproperties
{
	FireAnim="FireSmall"
	FireEndAnim=
	AimedFireAnim="SightFire"
}
