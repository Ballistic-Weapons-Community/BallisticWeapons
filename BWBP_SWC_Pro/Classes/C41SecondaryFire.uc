// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=5b57f524c914
//=============================================================================
// M50SecondaryFire.
//
// A grenade that bonces off walls and detonates a certain time after impact
// Good for scaring enemies out of dark corners and not much else
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class C41SecondaryFire extends BallisticProProjectileFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var   bool		bLoaded;

simulated function bool CheckGrenade()
{
	local int channel;
	local name seq;
	local float frame, rate;

	if (!bLoaded)
	{
		weapon.GetAnimParams(channel, seq, frame, rate);
		if (seq == C41AssaultRifle(Weapon).GrenadeLoadAnim)
			return false;
		C41AssaultRifle(Weapon).LoadGrenade();
		bIsFiring=false;
		return false;
	}
	return true;
}

simulated event ModeDoFire()
{
	if (!AllowFire())
		return;
	if (!CheckGrenade())
		return;
	Super.ModeDoFire();
	bLoaded = false;
}
defaultproperties
{
	bLoaded=True
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	bUseWeaponMag=False
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	FlashBone="tip2"
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50GrenFire')
	bSplashDamage=True
	bRecommendSplashDamage=True
	bTossed=True
	bFireOnRelease=True
	bModeExclusive=False
	PreFireAnim="GrenadePrepFire"
	FireAnim="GrenadeFire"
	FireForce="AssaultRifleAltFire"
	FireRate=2.000000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_M920Grenades'
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-20.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.000000
	ProjectileClass=Class'BWBP_SWC_Pro.C41Grenade'
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}
