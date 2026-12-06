//=============================================================================
// MDKParams_PrimaryEffect.
//
// The values most MDK PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MDKParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_SWC_Pro.DTMDKSMG'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTMDKSMGHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTMDKSMG'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_SWC_Pro.MDKFlashEmitter'
	Chaos=0.025000
	FireSound=(Sound=SoundGroup'BWBP_SWC_Sounds.MDK.MDK-Fire',Volume=1.000000,Radius=384.000000)
}
