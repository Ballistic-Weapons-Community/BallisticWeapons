//=============================================================================
// R9000EParams_PrimaryRADEffect.
//
// The values most R9000E PrimaryRADEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class R9000EParams_PrimaryRADEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=30000.000000,Max=30000.000000)
	HeadMult=1.5f
	LimbMult=0.9f
	DamageType=Class'BWBP_APC_Pro.DTR9000ERifleRad'
	DamageTypeHead=Class'BWBP_APC_Pro.DTR9000ERifleRadHead'
	DamageTypeArm=Class'BWBP_APC_Pro.DTR9000ERifleRad'
	PDamageFactor=0.800000
	MuzzleFlashClass=Class'BWBP_APC_Pro.R9000EFlashEmitterRad'
	Recoil=378.000000
	Chaos=0.500000
	BotRefireRate=0.4
	WarnTargetPct=0.5
	FireSound=(Sound=Sound'BWBP_APC_Sounds.R9000E.R9000E-Fire4',Volume=2.000000,Radius=1024.000000)
}
