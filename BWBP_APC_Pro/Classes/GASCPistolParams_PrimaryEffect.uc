//=============================================================================
// GASCPistolParams_PrimaryEffect.
//
// The values most GASCPistol PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class GASCPistolParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	Damage=35
	DamageType=Class'BWBP_APC_Pro.DTGASCPistol'
	DamageTypeHead=Class'BWBP_APC_Pro.DTGASCPistolHead'
	DamageTypeArm=Class'BWBP_APC_Pro.DTGASCPistol'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_APC_Pro.GASCFlashEmitter'
	FlashScaleFactor=0.10000
	BotRefireRate=0.900000
	WarnTargetPct=0.300000
	FireSound=(Sound=SoundGroup'BWBP_APC_Sounds.GASC.Gaucho-Fire',Volume=1.200000)
}
