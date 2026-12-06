//=============================================================================
// TridentMachinegunParams_SecondaryEffect.
//
// The values most TridentMachinegun SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class TridentMachinegunParams_SecondaryEffect extends ShotgunEffectParams;

defaultproperties
{
	TraceRange=(Min=2048.000000,Max=2048.000000)
	RangeAtten=0.350000
	TracerClass=Class'BWBP_SKC_Pro.TraceEmitter_ShotgunHE'
	ImpactManager=Class'BWBP_SKC_Pro.IM_ShellHE'
	DamageType=Class'BWBP_SKC_Pro.DT_SK410Shotgun'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_SK410ShotgunHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_SK410Shotgun'
	MuzzleFlashClass=Class'BallisticProV55.M353FlashEmitter'
	FlashScaleFactor=0.500000
	Recoil=378.000000
	Chaos=0.400000
	BotRefireRate=0.900000
	WarnTargetPct=0.500000
	Inaccuracy=(X=256,Y=256)
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.M781.M781-Blast',Volume=1.300000)
}
