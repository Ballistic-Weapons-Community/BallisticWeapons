// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=a15d54fb7380
//=============================================================================
// A73PrimaryFire.
//
// A73 primary fire is a fast moving projectile that goes through enemies and
// isn't hard to spot
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A74PrimaryFire extends BallisticProProjectileFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated event ModeTick(float DT)
{
	Super.ModeTick(DT);

	if (Weapon.SoundPitch != 56)
	{
		if (Instigator.DrivenVehicle!=None)
			Weapon.SoundPitch = 56;
		else
			Weapon.SoundPitch = Max(56, Weapon.SoundPitch - 8*DT);
	}
}

function PlayFiring()
{
	Super.PlayFiring();

	Weapon.SoundPitch = Min(150, Weapon.SoundPitch + 8);
}
defaultproperties
{
	SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
	MuzzleFlashClass=Class'BWBP_SWC_Pro.A74FlashEmitter'
	XInaccuracy=2.000000
	YInaccuracy=2.000000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	bPawnRapidFireAnim=True
	FireEndAnim=
	TweenTime=0.000000
	FireRate=0.300000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_A74Cells'
	ShakeRotMag=(X=32.000000,Y=8.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=1.500000
	ShakeOffsetMag=(X=-3.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.500000
	ProjectileClass=Class'BWBP_SWC_Pro.A74Projectile'
	WarnTargetPct=0.200000
}
