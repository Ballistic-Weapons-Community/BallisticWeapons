//=============================================================================
// MG36TW_Params_PrimaryEffect.
//
// The values most MG36TW_ PrimaryEffect blocks share (9 blocks in Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class MG36TW_Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DecayRange=(Min=0.0,Max=0.0)
	DamageType=Class'BWBP_SKC_Pro.DT_MG36Assault'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_MG36AssaultHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_MG36Assault'
	bPenetrate=True
	PDamageFactor=0.6
	WallPDamageFactor=0.4
	SpreadMode=FSM_Rectangle
	MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
	FlashScaleFactor=0.400000
	Inaccuracy=(X=3,Y=3)
	WarnTargetPct=0.200000
}
