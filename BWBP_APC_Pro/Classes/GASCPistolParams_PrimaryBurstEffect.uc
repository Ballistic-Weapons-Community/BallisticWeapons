//=============================================================================
// GASCPistolParams_PrimaryBurstEffect.
//
// The values most GASCPistol PrimaryBurstEffect blocks share (2 blocks in Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class GASCPistolParams_PrimaryBurstEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=900.000000,Max=4000.000000) //10mm Inc
	WaterTraceRange=4000.0
	DecayRange=(Min=0.0,Max=0.0)
	Damage=35.0
	HeadMult=2.2
	LimbMult=0.6
	DamageType=Class'BWBP_APC_Pro.DTGASCPistol'
	DamageTypeHead=Class'BWBP_APC_Pro.DTGASCPistolHead'
	DamageTypeArm=Class'BWBP_APC_Pro.DTGASCPistol'
	PenetrationEnergy=11.000000
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_APC_Pro.GASCFlashEmitter'
	FlashScaleFactor=0.10000
	BotRefireRate=0.900000
	WarnTargetPct=0.300000
	FireSound=(Sound=SoundGroup'BWBP_APC_Sounds.GASC.Gaucho-Fire',Volume=1.200000)
	Recoil=725.000000
	Chaos=0.120000
	Inaccuracy=(X=16,Y=16)
}
