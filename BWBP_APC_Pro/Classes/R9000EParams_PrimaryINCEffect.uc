//=============================================================================
// R9000EParams_PrimaryINCEffect.
//
// The values most R9000E PrimaryINCEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class R9000EParams_PrimaryINCEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=30000.000000,Max=30000.000000)
	HeadMult=1.5f
	LimbMult=0.9f
	DamageType=Class'BWBP_APC_Pro.DTR9000ERifleInc'
	DamageTypeHead=Class'BWBP_APC_Pro.DTR9000ERifleIncHead'
	DamageTypeArm=Class'BWBP_APC_Pro.DTR9000ERifleInc'
	PDamageFactor=0.800000
	MuzzleFlashClass=Class'BWBP_APC_Pro.R9000EFlashEmitter'
	Recoil=378.000000
	Chaos=0.500000
	BotRefireRate=0.4
	WarnTargetPct=0.5
	FireSound=(Sound=Sound'BWBP_APC_Sounds.R9000E.R9000E-Fire2',Volume=2.000000,Radius=1024.000000)
}
