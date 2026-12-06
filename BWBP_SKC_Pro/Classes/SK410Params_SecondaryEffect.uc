//=============================================================================
// SK410Params_SecondaryEffect.
//
// The values most SK410 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class SK410Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.SK410HEProjectile'
	SpawnOffset=(X=20.000000,Y=9.000000,Z=-9.000000)
	MaxSpeed=15000.000000
	AccelSpeed=3000.000000
	DamageRadius=256.000000
	MomentumTransfer=100000.000000
	MuzzleFlashClass=Class'BWBP_SKC_Pro.SK410HeatEmitter'
	FlashScaleFactor=0.500000
	Chaos=0.450000
	BotRefireRate=0.6
	WarnTargetPct=0.4
}
