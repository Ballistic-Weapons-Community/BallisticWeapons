//=============================================================================
// A49Params_AltEffect.
//
// The values most A49 AltEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class A49Params_AltEffect extends FireEffectParams;

defaultproperties
{
	FlashScaleFactor=1.200000
	Chaos=0.500000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.A49.A49-ShockWave',Volume=2.000000)
	WarnTargetPct=0.100000
	Heat=9
}
