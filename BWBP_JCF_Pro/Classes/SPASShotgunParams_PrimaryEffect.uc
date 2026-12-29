//=============================================================================
// SPASShotgunParams_PrimaryEffect.
//
// The values most SPASShotgun PrimaryEffect blocks share (8 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SPASShotgunParams_PrimaryEffect extends ShotgunEffectParams;

defaultproperties
{
	DamageType=Class'BWBP_JCF_Pro.DTSPASShotgun'
	DamageTypeHead=Class'BWBP_JCF_Pro.DTSPASShotgunHead'
	DamageTypeArm=Class'BWBP_JCF_Pro.DTSPASShotgun'
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
	FlashScaleFactor=0.35
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}
