//=============================================================================
// AY90Params_Recoil.
//
// The values most AY90 Recoil blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AY90Params_Recoil extends RecoilParams;

defaultproperties
{
	XCurve=(Points=(,(InVal=0.100000,OutVal=0.010000),(InVal=0.150000,OutVal=0.100000),(InVal=0.250000,OutVal=0.200000),(InVal=0.600000,OutVal=-0.200000),(InVal=0.700000,OutVal=-0.250000),(InVal=1.000000,OutVal=0.100000)))
	YCurve=(Points=(,(InVal=0.100000,OutVal=0.090000),(InVal=0.150000,OutVal=0.150000),(InVal=0.250000,OutVal=0.120000),(InVal=0.600000,OutVal=-0.150000),(InVal=0.700000,OutVal=0.050000),(InVal=500000.000000,OutVal=0.500000)))
	PitchFactor=0.800000
	YawFactor=0.800000
	XRandFactor=0.300000
	YRandFactor=0.300000
	MaxRecoil=1024.000000
	DeclineTime=1.500000
	HipMultiplier=1.000000
	CrouchMultiplier=0.600000
}
