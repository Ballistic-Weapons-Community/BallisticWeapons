//=============================================================================
// R9000EParams_PrimarySTDEffect.
//
// The values most R9000E PrimarySTDEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class R9000EParams_PrimarySTDEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=30000.000000,Max=30000.000000)
	Damage=100
	DamageType=Class'BWBP_APC_Pro.DTR9000ERifle'
	DamageTypeHead=Class'BWBP_APC_Pro.DTR9000ERifleHead'
	DamageTypeArm=Class'BWBP_APC_Pro.DTR9000ERifle'
	PDamageFactor=0.800000
	MuzzleFlashClass=Class'BWBP_APC_Pro.R9000EFlashEmitter'
	Recoil=378.000000
	Chaos=0.500000
	BotRefireRate=0.4
	WarnTargetPct=0.5
	FireSound=(Sound=Sound'BWBP_APC_Sounds.R9000E.R9000E-Fire1',Volume=2.000000,Radius=1024.000000)
}
