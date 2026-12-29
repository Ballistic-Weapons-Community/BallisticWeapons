//=============================================================================
// X82TW_Params_Aim.
//
// The values most X82TW_ Aim blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class X82TW_Params_Aim extends AimParams;

defaultproperties
{
	AimSpread=(Min=0,Max=0)
	SprintOffset=(Pitch=-1000,Yaw=-2048)
	JumpOffset=(Pitch=-6000,Yaw=2000)
	ADSMultiplier=0.1
	AimDamageThreshold=2000.000000
	AimAdjustTime=0.600000
	ChaosDeclineTime=1.200000
}
