//=============================================================================
// FM14ShotgunParams_Recoil.
//
// The values most FM14Shotgun Recoil blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FM14ShotgunParams_Recoil extends RecoilParams;

defaultproperties
{
	ViewBindFactor=0.25
	XCurve=(Points=(,(InVal=0.200000,OutVal=0.10000),(InVal=0.350000,OutVal=0.13000),(InVal=0.550000,OutVal=0.230000),(InVal=0.800000,OutVal=0.35000),(InVal=1.000000,OutVal=0.45)))
	YCurve=(Points=(,(InVal=0.150000,OutVal=0.150000),(InVal=0.40000,OutVal=0.50000),(InVal=0.600000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
	XRandFactor=0.100000
	YRandFactor=0.100000
	DeclineTime=0.500000
	DeclineDelay=0.75
}
