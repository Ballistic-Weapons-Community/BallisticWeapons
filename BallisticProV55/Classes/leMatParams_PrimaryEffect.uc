//=============================================================================
// leMatParams_PrimaryEffect.
//
// The values most leMat PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class leMatParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=8000.000000,Max=8000.000000)
	PenetrationEnergy=24
	DamageType=Class'BallisticProV55.DTleMatRevolver'
	DamageTypeHead=Class'BallisticProV55.DTleMatrevolverHead'
	DamageTypeArm=Class'BallisticProV55.DTleMatRevolver'
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.D49FlashEmitter'
	FlashScaleFactor=0.600000
	BotRefireRate=0.9
	FireSound=(Sound=Sound'BW_Core_WeaponSound.leMat.LM-Fire',Volume=1.200000)
}
