//=============================================================================
// PS9mParams_SecondaryEffect.
//
// The values most PS9m SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class PS9mParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_SKC_Pro.PS9mMedDart'
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	Speed=6500.000000
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Stealth.Stealth-DartFire',Volume=1.350000)
}
