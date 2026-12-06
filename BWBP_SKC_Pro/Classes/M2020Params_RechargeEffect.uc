//=============================================================================
// M2020Params_RechargeEffect.
//
// The values most M2020 RechargeEffect blocks share (4 blocks in Comp, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M2020Params_RechargeEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=30000.000000,Max=30000.000000)
	PenetrationEnergy=100
	DamageType=Class'BWBP_SKC_Pro.DT_M2020Pwr'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_M2020HeadPwr'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_M2020LimbPwr'
	PenetrateForce=600
	bPenetrate=True
	PDamageFactor=0.750000
	WallPDamageFactor=0.750000
	PushbackForce=120.000000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.M2020FlashEmitter'
	BotRefireRate=0.500000
	WarnTargetPct=0.400000
}
