//=============================================================================
// PD97Params_PrimaryEffect_shotgun.
//
// The values most PD97 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class PD97Params_PrimaryEffect_shotgun extends ShotgunEffectParams;

defaultproperties
{
	TraceRange=(Min=5000.000000,Max=5000.000000)
	RangeAtten=0.750000
	TraceCount=6
	TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
	ImpactManager=Class'BallisticProV55.IM_Shell'
	Damage=10
	DamageType=Class'BWBP_OP_Pro.DTPD97Shotgun'
	DamageTypeHead=Class'BWBP_OP_Pro.DTPD97ShotgunHead'
	DamageTypeArm=Class'BWBP_OP_Pro.DTPD97Shotgun'
	PenetrationEnergy=4.000000
	PenetrateForce=100
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
	Recoil=768.000000
	Chaos=0.500000
	Inaccuracy=(X=400,Y=400)
	BotRefireRate=0.700000
	WarnTargetPct=0.500000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.AH104.AH104-Fire',Volume=1.100000,Radius=256.000000)
}
