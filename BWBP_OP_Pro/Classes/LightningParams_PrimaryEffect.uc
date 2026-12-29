//=============================================================================
// LightningParams_PrimaryEffect.
//
// The values most Lightning PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class LightningParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=30000.000000,Max=30000.000000)
	DamageType=Class'BWBP_OP_Pro.DT_LightningRifle'
	DamageTypeHead=Class'BWBP_OP_Pro.DT_LightningHead'
	DamageTypeArm=Class'BWBP_OP_Pro.DT_LightningRifle'
	FireSound=(Sound=Sound'BWBP_OP_Sounds.Lightning.LightningGunShot',Volume=1.600000,Radius=1024.000000)
	PDamageFactor=0.800000
	MuzzleFlashClass=Class'BWBP_OP_Pro.LightningFlashEmitter'
	FlashScaleFactor=0.600000
	PushbackForce=256.000000
	Chaos=0.800000
	BotRefireRate=0.400000
	WarnTargetPct=0.500000
}
