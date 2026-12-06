//=============================================================================
// E23Params_SeriesEffect.
//
// The values most E23 SeriesEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class E23Params_SeriesEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BallisticProV55.E23Projectile_Std'
	MuzzleFlashClass=Class'BallisticProV55.E23FlashEmitter'
	AccelSpeed=100000.000000
	FlashScaleFactor=0.750000
	FireSound=(Sound=Sound'BW_Core_WeaponSound.VPR.VPR-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	Chaos=0.06
	WarnTargetPct=0.1
}
