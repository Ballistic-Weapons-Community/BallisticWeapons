//=============================================================================
// ProtonParams_ProtonRecoil.
//
// The values most Proton ProtonRecoil blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class ProtonParams_ProtonRecoil extends RecoilParams;

defaultproperties
{
	XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=-0.045000),(InVal=0.300000,OutVal=0.100000),(InVal=0.600000,OutVal=-0.200000),(InVal=0.700000,OutVal=0.250000),(InVal=1.000000)))
	YCurve=(Points=(,(InVal=0.100000,OutVal=0.050000),(InVal=0.200000,OutVal=0.200000),(InVal=0.300000,OutVal=0.300000),(InVal=0.600000,OutVal=0.600000),(InVal=0.700000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
	XRandFactor=0.250000
	YRandFactor=0.250000
	DeclineTime=1.500000
	DeclineDelay=0.250000
	HipMultiplier=3.5
}
