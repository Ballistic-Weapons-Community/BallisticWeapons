//=============================================================================
// CryoLanceParams_Recoil.
//
// The values most CryoLance Recoil blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CryoLanceParams_Recoil extends RecoilParams;

defaultproperties
{
	XCurve=(Points=(,(InVal=0.100000,OutVal=0.080000),(InVal=0.25000,OutVal=0.2000),(InVal=0.3500000,OutVal=0.150000),(InVal=0.4800000,OutVal=0.20000),(InVal=0.600000,OutVal=-0.050000),(InVal=0.750000,OutVal=0.0500000),(InVal=0.900000,OutVal=0.15),(InVal=1.000000,OutVal=0.3)))
	YCurve=(Points=(,(InVal=0.200000,OutVal=0.250000),(InVal=0.400000,OutVal=0.500000),(InVal=0.600000,OutVal=0.800000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
	XRandFactor=0.050000
	YRandFactor=0.050000
	DeclineTime=0.500000
	DeclineDelay=0.140000
	ViewBindFactor=0.4
}
