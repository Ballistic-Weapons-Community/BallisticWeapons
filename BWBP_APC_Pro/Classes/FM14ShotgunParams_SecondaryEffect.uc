//=============================================================================
// FM14ShotgunParams_SecondaryEffect.
//
// The values most FM14Shotgun SecondaryEffect blocks share (4 blocks in Arena, Classic, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class FM14ShotgunParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_APC_Pro.FM14FlakGrenade'
	Speed=3500.000000
	Damage=15
	DamageRadius=256.000000
	FlashScaleFactor=2.000000
	Recoil=1280.000000
	Chaos=0.500000
	BotRefireRate=0.3
	WarnTargetPct=0.75
	FireSound=(Sound=Sound'BWBP_OP_Sounds.FM13.FM13-Fire',Volume=1.300000)
}
