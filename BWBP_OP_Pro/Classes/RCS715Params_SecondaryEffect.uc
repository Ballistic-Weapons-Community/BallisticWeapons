//=============================================================================
// RCS715Params_SecondaryEffect.
//
// The values most RCS715 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class RCS715Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_OP_Pro.RCS715Projectile'
	SpawnOffset=(X=20.000000,Y=9.000000,Z=-9.000000)
	MaxSpeed=15000.000000
	AccelSpeed=3000.000000
	Damage=50
	DamageRadius=128.000000
	MomentumTransfer=0.000000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.MK781FlashEmitter'
	FlashScaleFactor=0.500000
	Recoil=650.000000
	Chaos=0.450000
	BotRefireRate=0.600000
	WarnTargetPct=0.400000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Misc.GL-Fire',Volume=1.300000)
}
