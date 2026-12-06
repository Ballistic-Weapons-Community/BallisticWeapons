//=============================================================================
// SuperchargerParams_PrimaryEffect.
//
// The values most Supercharger PrimaryEffect blocks share (5 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SuperchargerParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=12000.000000,Max=13000.000000)
	RangeAtten=0.950000
	DamageType=Class'BWBP_SKC_Pro.DT_SuperchargeZapped'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_SuperchargeZapped'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_SuperchargeZapped'
	PenetrateForce=180
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_SKC_Pro.PlasmaFlashEmitter'
	FlashScaleFactor=0.400000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Supercharger.SC-FireSingle',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	Chaos=0.01
	WarnTargetPct=0.200000
}
