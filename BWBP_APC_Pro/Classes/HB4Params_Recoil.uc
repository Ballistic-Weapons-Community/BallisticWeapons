//=============================================================================
// HB4Params_Recoil.
//
// The values most HB4 Recoil blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class HB4Params_Recoil extends RecoilParams;

defaultproperties
{
	XCurve=(Points=(,(InVal=0.200000,OutVal=-0.100000),(InVal=0.300000,OutVal=-0.200000),(InVal=1.000000,OutVal=-0.300000)))
	YCurve=(Points=(,(InVal=0.300000,OutVal=0.500000),(InVal=1.000000,OutVal=1.000000)))
	YawFactor=0.000000
	XRandFactor=0.400000
	YRandFactor=0.400000
	MaxRecoil=6144.000000
	DeclineDelay=0.500000
}
