//=============================================================================
// AK91Params_PrimaryEffect.
//
// The values most AK91 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class AK91Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=12000.000000,Max=13000.000000)
	DamageType=Class'BWBP_SKC_Pro.DT_AK91Zapped'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_AK91Zapped'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_AK91Zapped'
	MuzzleFlashClass=Class'BWBP_SKC_Pro.PlasmaFlashEmitter'
	Recoil=128.000000
	FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.rpk940.rpk-Fire',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
	WarnTargetPct=0.200000
}
