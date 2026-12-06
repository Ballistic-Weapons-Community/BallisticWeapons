//=============================================================================
// R9000EParams_Recoil.
//
// The values most R9000E Recoil blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class R9000EParams_Recoil extends RecoilParams;

defaultproperties
{
	ViewBindFactor=0.2
	CrouchMultiplier=0.600000
	XCurve=(Points=(,(InVal=0.1,OutVal=0.12),(InVal=0.2,OutVal=0.16),(InVal=0.40000,OutVal=0.250000),(InVal=0.50000,OutVal=0.30000),(InVal=0.600000,OutVal=0.370000),(InVal=0.700000,OutVal=0.4),(InVal=0.800000,OutVal=0.50000),(InVal=1.000000,OutVal=0.55)))
	XRandFactor=0.10000
	YRandFactor=0.10000
	DeclineDelay=1.25
	DeclineTime=1.000000
}
