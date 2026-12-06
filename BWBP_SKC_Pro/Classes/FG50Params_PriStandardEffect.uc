//=============================================================================
// FG50Params_PriStandardEffect.
//
// The values most FG50 PriStandardEffect blocks share (3 blocks in Comp, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FG50Params_PriStandardEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=15000.000000,Max=15000.000000)
	HeadMult=3
	LimbMult=0.75
	DamageType=Class'BWBP_SKC_Pro.DT_FG50Torso'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_FG50Head'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_FG50Limb'
	PenetrateForce=150
	PDamageFactor=0.800000
	WallPDamageFactor=0.800000
	PushbackForce=150.000000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.FG50FlashEmitter'
	FlashScaleFactor=1.000000
	Recoil=2048.000000
	Chaos=0.200000
	WarnTargetPct=0.400000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.AS50.FG50-Fire',Volume=7.100000,Slot=SLOT_Interact,bNoOverride=False)
}
