//=============================================================================
// LightningParams_SecondaryEffect.
//
// The values most Lightning SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class LightningParams_SecondaryEffect extends ProjectileEffectParams;

defaultproperties
{
	ProjectileClass=Class'BWBP_OP_Pro.LightningProjectile'
	FireSound=(Sound=Sound'BWBP_SKC_Sounds.Misc.LS14-EnergyRocket',Volume=1.000000,Slot=SLOT_Interact,bNoOverride=False)
	PushbackForce=256.000000
	MuzzleFlashClass=Class'BWBP_OP_Pro.LightningFlashEmitter'
	FlashScaleFactor=0.600000
	Recoil=400.000000
	Chaos=0.800000
	BotRefireRate=0.400000
	WarnTargetPct=0.500000
}
