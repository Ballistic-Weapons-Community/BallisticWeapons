//=============================================================================
// M290Params_PrimaryEffect.
//
// The values most M290 PrimaryEffect blocks share (5 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M290Params_PrimaryEffect extends ShotgunEffectParams;

defaultproperties
{
	TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
	ImpactManager=Class'BallisticProV55.IM_Shell'
	DamageType=Class'BallisticProV55.DTM290Shotgun'
	DamageTypeHead=Class'BallisticProV55.DTM290ShotgunHead'
	DamageTypeArm=Class'BallisticProV55.DTM290Shotgun'
	MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
	FlashScaleFactor=1.200000
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.M290.M290Fire',Volume=1.500000)
}
