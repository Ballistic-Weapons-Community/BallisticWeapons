//=============================================================================
// SPASShotgunParams_SecondaryEffect_shotgun.
//
// The values most SPASShotgun SecondaryEffect blocks share (3 blocks in Arena, Classic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SPASShotgunParams_SecondaryEffect_shotgun extends ShotgunEffectParams;

defaultproperties
{
	TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
	ImpactManager=Class'BallisticProV55.IM_Shell'
	DamageType=Class'BWBP_JCF_Pro.DTSPASShotgun'
	DamageTypeHead=Class'BWBP_JCF_Pro.DTSPASShotgunHead'
	DamageTypeArm=Class'BWBP_JCF_Pro.DTSPASShotgun'
	PenetrateForce=100
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
	FlashScaleFactor=0.1
	Chaos=0.500000
	BotRefireRate=0.900000
	WarnTargetPct=0.500000
}
