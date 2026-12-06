//=============================================================================
// FC01Params_PhotonPrimaryEffect.
//
// The values most FC01 PhotonPrimaryEffect blocks share (3 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FC01Params_PhotonPrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=8000.000000,Max=12000.000000)
	RangeAtten=0.100000
	Damage=22
	DamageType=Class'BWBP_OP_Pro.DT_FC01Photon'
	DamageTypeHead=Class'BWBP_OP_Pro.DT_FC01PhotonHead'
	DamageTypeArm=Class'BWBP_OP_Pro.DT_FC01Photon'
	PenetrateForce=180
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_SKC_Pro.LS14FlashEmitter'
	FlashScaleFactor=0.200000
	Recoil=70.000000
	Chaos=0.032000
	WarnTargetPct=0.200000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Misc.F2000-FireAlt1',Volume=1.300000)
}
