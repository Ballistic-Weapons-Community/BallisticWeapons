//=============================================================================
// TyphonPDWParams_PrimaryEffect.
//
// The values most TyphonPDW PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class TyphonPDWParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_SKC_Pro.DT_TyphonPDW'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_TyphonPDWHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_TyphonPDW'
	TraceRange=(Max=6000.000000)
	Inaccuracy=(X=32,Y=32)
	PenetrateForce=150
	bPenetrate=True
	FlashScaleFactor=0.50000
	Chaos=0.150000
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}
