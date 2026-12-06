//=============================================================================
// ZX98Params_SecondaryEffect.
//
// The values most ZX98 SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class ZX98Params_SecondaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=15000.000000,Max=20000.000000)
	RangeAtten=0.350000
	DamageType=Class'BWBP_APC_Pro.DTZX98Gauss'
	DamageTypeHead=Class'BWBP_APC_Pro.DTZX98GaussHead'
	DamageTypeArm=Class'BWBP_APC_Pro.DTZX98Gauss'
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_APC_Pro.ZX98SFlashEmitter'
	Chaos=0.032000
	WarnTargetPct=0.200000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.AH104.AH104-QFire',Volume=1.500000)
}
