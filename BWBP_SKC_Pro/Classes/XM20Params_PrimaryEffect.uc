//=============================================================================
// XM20Params_PrimaryEffect.
//
// The values most XM20 PrimaryEffect blocks share (5 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class XM20Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=5000.000000,Max=7500.000000)
	Damage=20
	DamageType=Class'BWBP_SKC_Pro.DT_XM20_Body'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_XM20_Head'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_XM20_Body'
	PenetrateForce=600
	MuzzleFlashClass=Class'BWBP_SKC_Pro.XM20FlashEmitter'
	FlashScaleFactor=0.300000
	BotRefireRate=0.90
	WarnTargetPct=0.10000
	FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.XM20.XM20-PulseFire',Volume=1.350000)
}
