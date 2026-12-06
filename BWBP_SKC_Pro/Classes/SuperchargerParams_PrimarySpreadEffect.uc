//=============================================================================
// SuperchargerParams_PrimarySpreadEffect.
//
// The values most Supercharger PrimarySpreadEffect blocks share (3 blocks in Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SuperchargerParams_PrimarySpreadEffect extends InstantEffectParams;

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
	Recoil=100
	Chaos=0.01
	Inaccuracy=(X=512,Y=512)
	WarnTargetPct=0.200000
}
