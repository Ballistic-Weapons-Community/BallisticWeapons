//=============================================================================
// MJ51Params_PrimaryEffect.
//
// The values most MJ51 PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MJ51Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=10000.000000,Max=13000.000000)
	DecayRange=(Min=1575,Max=3675)
	PenetrationEnergy=32
	RangeAtten=0.900000
	Damage=26
	DamageType=Class'BWBP_APC_Pro.DTMJ51Assault'
	DamageTypeHead=Class'BWBP_APC_Pro.DTMJ51AssaultHead'
	DamageTypeArm=Class'BWBP_APC_Pro.DTMJ51AssaultLimb'
	PenetrateForce=18
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_SKC_Pro.G51FlashEmitter'
	FlashScaleFactor=0.450000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.MJ51.MJ55-Fire')
	Recoil=128.000000
	Chaos=0.040000
	WarnTargetPct=0.200000
}
