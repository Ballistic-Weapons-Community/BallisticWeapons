// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=7ba0ea1a72d3
//=============================================================================
// G5PrimaryFire.
//
// Rocket launching primary fire for G5
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A700PrimaryFire extends BallisticProProjectileFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Sounds.uax
var() class<Actor>	HatchSmokeClass;
var   Actor			HatchSmoke;
var() Sound			SteamSound;

simulated function bool AllowFire()
{
    return Super.AllowFire();
}

simulated event ModeDoFire()
{
    if (!AllowFire())
        return;

	if (class'BallisticReplicationInfo'.default.bNoReloading && BW.AmmoAmount(0) > 1)
	{
		Weapon.SetBoneScale (0, 1.0, 'RocketBone');
		Weapon.ThirdPersonActor.SetBoneScale (0, 1.0, 'RocketBone');
	}
	else if (BW.MagAmmo < 2)
	{
		Weapon.SetBoneScale (0, 0.0, 'RocketBone');
		Weapon.ThirdPersonActor.SetBoneScale (0, 0.0, 'RocketBone');
	}
	Super.ModeDoFire();
}

function SpawnProjectile (Vector Start, Rotator Dir)
{
	Proj = Spawn (ProjectileClass,,, Start, Dir);
	Proj.Instigator = Instigator;

}
defaultproperties
{
	HatchSmokeClass=Class'BallisticProV55.G5HatchEmitter'
	SteamSound=Sound'BW_Core_WeaponSound.G5.G5-Steam'
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-3.000000)
	bCockAfterFire=True
	MuzzleFlashClass=Class'BWBP_SWC_Pro.A700FlashEmitter'
	XInaccuracy=4.000000
	YInaccuracy=4.000000
	BallisticFireSound=(Sound=Sound'BWBP_SkrithInv_Sounds.SkrithRL.rocket_fire2')
	bSplashDamage=True
	bRecommendSplashDamage=True
	FireEndAnim=
	TweenTime=0.000000
	FireRate=0.800000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_A700Rockets'
	ShakeRotMag=(X=128.000000,Y=64.000000,Z=16.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.500000
	ShakeOffsetMag=(X=-20.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.500000
	ProjectileClass=Class'BWBP_SWC_Pro.A700Rocket'
	BotRefireRate=0.500000
	WarnTargetPct=0.300000
}
