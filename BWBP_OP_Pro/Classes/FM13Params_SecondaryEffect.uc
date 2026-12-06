//=============================================================================
// FM13Params_SecondaryEffect.
//
// The values most FM13 SecondaryEffect blocks share (8 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FM13Params_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	Speed=3500.000000
	Damage=30
	DamageRadius=64.000000
	FlashScaleFactor=2.000000
	Recoil=1280.000000
	Chaos=0.500000
	BotRefireRate=0.3
	WarnTargetPct=0.75
	FireSound=(Sound=Sound'BWBP_OP_Sounds.FM13.FM13-Fire',Volume=1.300000)
}
