//=============================================================================
// FM14ShotgunParams_PrimaryEffect.
//
// The values most FM14Shotgun PrimaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FM14ShotgunParams_PrimaryEffect extends ShotgunEffectParams;

defaultproperties
{
	TraceRange=(Min=3072.000000,Max=3072.000000)
	RangeAtten=0.15000
	TraceCount=1
	TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
	ImpactManager=Class'BallisticProV55.IM_BigBulletHMG'
	Damage=80
	DamageType=Class'BWBP_APC_Pro.DTFM14Shotgun'
	DamageTypeHead=Class'BWBP_APC_Pro.DTFM14ShotgunHead'
	DamageTypeArm=Class'BWBP_APC_Pro.DTFM14Shotgun'
	MuzzleFlashClass=Class'BWBP_APC_Pro.FM14FlashEmitter'
	FlashScaleFactor=1.000000
	Recoil=768.000000
	Chaos=0.30000
	BotRefireRate=0.7
	WarnTargetPct=0.5
	SpreadMode=FSM_Rectangle
	Inaccuracy=(X=200,Y=200)
	FireSound=(Sound=Sound'BWBP_OP_Sounds.FM13.FM13-Fire',Volume=1.300000)
}
