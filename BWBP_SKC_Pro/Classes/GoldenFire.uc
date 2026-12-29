// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=10b2d8a50828
//  =============================================================================
//   AH104PrimaryFire.
//  
//   An extremely strong bullet. Insanely strong.
//  
//   
//   
//  =============================================================================
class GoldenFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SKBP10_Sounds.uax
//Do the spread on the client side
function PlayFiring()
{
	if (BW.MagAmmo - ConsumedLoad < 2)
	{
		BW.IdleAnim = 'OpenIdle';
		BW.ReloadAnim = 'OpenReload';
		FireAnim = 'OpenFire';
	}
	else
	{
		BW.IdleAnim = 'Idle';
		BW.ReloadAnim = 'Reload';
		FireAnim = 'Fire';
	}
	super.PlayFiring();
}
defaultproperties
{
	TraceRange=(Min=50000.000000,Max=50000.000000)
	Damage=(Min=2500.000000,Max=2500.000000)
	DamageType=Class'BWBP_SKC_Pro.DTGolden'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTGoldenHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTGolden'
	KickForce=35000
	PenetrateForce=250
	bPenetrate=True
	DryFireSound=(Sound=Sound'BW_Core_WeaponSound.D49.D49-DryFire',Volume=0.700000)
	bDryUncock=True
	MuzzleFlashClass=Class'BallisticProV55.M925FlashEmitter'
	FlashScaleFactor=1.100000
	BrassClass=Class'BallisticProV55.Brass_Pistol'
	BrassBone="tip"
	BrassOffset=(X=-30.000000,Y=1.000000)
	FireChaos=0.000000
	XInaccuracy=0.000001
	YInaccuracy=0.000001
	BallisticFireSound=(Sound=Sound'BWBP_SKBP10_Sounds.Eagle.GoldEagle-Fire',Volume=7.100000)
	FireEndAnim=
	TweenTime=0.000000
	AmmoClass=Class'BWBP_SKC_Pro.Ammo_GoldenBullet'
	ShakeRotMag=(X=128.000000,Y=64.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-5.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.000000
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}
